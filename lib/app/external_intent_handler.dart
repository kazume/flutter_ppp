import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_archive/flutter_archive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';

class ExternalIntentHandler extends StatefulWidget {
  final Widget child;

  const ExternalIntentHandler({Key key, @required this.child})
      : super(key: key);

  @override
  _ExternalIntentHandlerState createState() => _ExternalIntentHandlerState();
}

class _ExternalIntentHandlerState extends State<ExternalIntentHandler> {
  static final openUrlEventChannelName = 'com.widgetworkshop.ppp/openUrlEvents';
  final openUrlEvents = EventChannel(openUrlEventChannelName);

  final _dataFileImportBloc = DataFileImportBloc();
  Repository _repository;

  @override
  void initState() {
    super.initState();

    _repository = Provider.of<Repository>(context, listen: false);

    openUrlEvents
        .receiveBroadcastStream()
        .listen((event) => _dataFileImportBloc.processIncoming(event));

    _dataFileImportBloc.intentReceived.listen((trigger) {
      if (trigger) {
        final importStatus = _dataFileImportBloc.importStatus;

        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => SimpleDialog(
            children: [
              Text('import...', style: TextStyle(fontSize: 24.0)),
              Divider(),
              StreamBuilder<DataFileImportStatus>(
                  stream: importStatus,
                  builder: (context, snapshot) {
                    if (snapshot.data == DataFileImportStatus.infoAvailable) {
                      final briefing = _dataFileImportBloc.briefing;
                      if (briefing != null) {
                        return Text(
                            "Import briefing on ${briefing.name}, containing ${briefing.numberOfSlides} slides?");
                      } else {
                        return Text('ERROR',
                            style: TextStyle(color: Colors.red));
                      }
                    }

                    return Center(child: CircularProgressIndicator());
                  }),
              // Divider(),
              // Text(theUrl),
              Divider(),
              StreamBuilder<DataFileImportStatus>(
                  stream: importStatus,
                  builder: (context, snapshot) {
                    if (snapshot.data == DataFileImportStatus.infoAvailable) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          MaterialButton(
                              child: Text('Cancel'),
                              onPressed: () async {
                                await _dataFileImportBloc.cancel();
                                Navigator.pop(context);
                              }),
                          MaterialButton(
                              child: Text('Import',
                                  style: (_dataFileImportBloc.briefing == null)
                                      ? TextStyle(color: Colors.grey)
                                      : TextStyle()),
                              onPressed: (_dataFileImportBloc.briefing == null)
                                  ? null
                                  : () async {
                                      await _dataFileImportBloc.import(
                                          repository: _repository);
                                      Navigator.pop(context);
                                    }),
                        ],
                      );
                    }

                    return MaterialButton(
                        child: Text('OK'),
                        onPressed: () => Navigator.pop(context));
                  }),
            ],
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _dataFileImportBloc?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

enum DataFileImportStatus {
  extractingInfo,
  infoAvailable,
  importingAndCleanup,
  done,
}

class DataFileImportBloc {
  final _intentReceived = BehaviorSubject.seeded(false);
  ValueStream<bool> get intentReceived => _intentReceived.stream;

  final _importStatus = BehaviorSubject<DataFileImportStatus>();
  ValueStream<DataFileImportStatus> get importStatus => _importStatus.stream;

  Directory _temporaryDirectory;
  Briefing briefing;
  List<Slide> _slides;

  Future<void> processIncoming(String url) async {
    if ((_importStatus.value ?? DataFileImportStatus.done) ==
        DataFileImportStatus.done) {
      _intentReceived.add(true);
    }
    _importStatus.add(DataFileImportStatus.extractingInfo);
    briefing = null;

    //print('received URL: "$url"');

    Uri zipFileUri;
    try {
      zipFileUri = Uri.parse(url);
    } on FormatException catch (e) {
      print(e.message);
      //message = 'could not access file ${e.message}';
      _importStatus.add(DataFileImportStatus.infoAvailable);
      return;
    }
    //await Future.delayed(Duration(milliseconds: 1200));

    if (_temporaryDirectory == null) {
      final tempDir = await getTemporaryDirectory();
      _temporaryDirectory =
          Directory(tempDir.absolute.path + '/' + 'unzip_incoming');
    }

    if (await _temporaryDirectory.exists()) {
      await _temporaryDirectory.delete(recursive: true);
    }
    await _temporaryDirectory.create();

    //print('should extract to: $_temporaryDirectory');

    final zipFile = File.fromUri(zipFileUri);
    //print('reading from file: $zipFile');

    try {
      await ZipFile.extractToDirectory(
        zipFile: zipFile,
        destinationDir: _temporaryDirectory,
        // onExtracting: (zipEntry, progress) {
        //   print('${zipEntry.name} \t $progress');
        //   return ExtractOperation.extract;
        // },
      );
    } on PlatformException catch (e) {
      _importStatus.add(DataFileImportStatus.infoAvailable);
      return;
    }

    final briefingJson = File(_temporaryDirectory.absolute.path + '/b.json');
    final slidesJson = File(_temporaryDirectory.absolute.path + '/s.json');
    if (await briefingJson.exists() && await slidesJson.exists()) {
      briefing =
          Briefing.fromJson(jsonDecode(await briefingJson.readAsString()));

      Iterable slidesIterable = jsonDecode(await slidesJson.readAsString());
      _slides = slidesIterable.map((e) => Slide.fromJson(e)).toList();
    }

    _importStatus.add(DataFileImportStatus.infoAvailable);
    //print('extraction should be completed...');
  }

  Future<void> cancel() async => _cleanup();

  Future<void> _cleanup() async {
    _importStatus.add(DataFileImportStatus.importingAndCleanup);
    await _temporaryDirectory?.delete(recursive: true);
    briefing = null;
    _slides = null;
    _importStatus.add(DataFileImportStatus.done);
  }

  Future<void> import({@required Repository repository}) async {
    _importStatus.add(DataFileImportStatus.importingAndCleanup);

    final newBriefing = await repository.createBriefing(
      briefing.name,
      creationDate: briefing.createdAt,
    );

    for (final slide in _slides) {
      Slide newSlide = await repository.addSlideForBriefing(
          newBriefing.id, slide.type, slide.name, slide.content);
      newSlide.data = slide.data;
      newSlide.lastEdit = slide.lastEdit;
      await repository.updateSlideDataOf(newSlide);
    }

    await _cleanup();
  }

  void dispose() {
    _importStatus.close();
    _intentReceived.close();
  }
}
