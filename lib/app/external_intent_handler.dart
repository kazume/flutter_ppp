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
        .listen((event) => _dataFileImportBloc.process(event));

    _dataFileImportBloc.importStatus.listen((status) {
      if (status == DataFileImportStatus.receivedNewFile) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) {
            print('##');
            return SimpleDialog(
              children: [
                Text('import...', style: TextStyle(fontSize: 24.0)),
                Divider(),
                StreamBuilder<DataFileImportStatus>(
                    stream: _dataFileImportBloc.importStatus,
                    builder: (context, snapshot) {
                      if (snapshot.data == DataFileImportStatus.briefingReady) {
                        return Text(_dataFileImportBloc.message);
                      } else if (snapshot.data == DataFileImportStatus.error) {
                        return Text(_dataFileImportBloc.message,
                            style: TextStyle(color: Colors.red));
                      }
                      return Center(child: CircularProgressIndicator());
                    }),
                // Divider(),
                // Text(theUrl),
                Divider(),
                StreamBuilder<DataFileImportStatus>(
                    stream: _dataFileImportBloc.importStatus,
                    builder: (context, snapshot) {
                      if (snapshot.data == DataFileImportStatus.briefingReady) {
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
                                child: Text('Import'),
                                onPressed: () async {
                                  await _dataFileImportBloc.import(
                                      repository: _repository);
                                  Navigator.pop(context);
                                }),
                          ],
                        );
                      }
                      // _dataFileImportBloc.cancel();
                      return MaterialButton(
                          child: Text('OK'),
                          onPressed: () => Navigator.pop(context));
                    }),
              ],
            );
          },
        );
      }
    });

    // // TODO: ui part needs to be pimped by [ez]
    // await showDialog(
    //     context: context,
    //     builder: (buildContext) {
    //
    //     });

    // await destinationDirectory.delete(recursive: true);
    //
    // print('.');
    // }, onError: (error) {
    //   print('error from the UrlEvent: $error');
    // }, onDone: () => print('UrlEvent Channel is DONE.'));
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

enum DataFileImportStatus {
  idle,
  receivedNewFile,
  error,
  briefingReady,
  busy,
}

class DataFileImportBloc {
  final _importStatus =
      BehaviorSubject<DataFileImportStatus>.seeded(DataFileImportStatus.idle);
  ValueStream<DataFileImportStatus> get importStatus => _importStatus.stream;

  String message = '';
  Directory _destinationDirectory;
  Briefing _b;

  Future<void> process(String incomingUrl) async {
    _importStatus.add(DataFileImportStatus.receivedNewFile);
    _b = null;

    print('received URL: "$incomingUrl"');

    Uri zipFileUri;
    try {
      zipFileUri = Uri.parse(incomingUrl);
    } on FormatException catch (e) {
      print(e.message);
      message = 'could not access file ${e.message}';
      _importStatus.add(DataFileImportStatus.error);
      return;
    }
    await Future.delayed(Duration(milliseconds: 1200));

    final tempDir = await getTemporaryDirectory();
    _destinationDirectory =
        Directory(tempDir.absolute.path + '/' + 'unzip_incoming');

    if (await _destinationDirectory.exists()) {
      await _destinationDirectory.delete(recursive: true);
    }
    await _destinationDirectory.create();

    print('should extract to: $_destinationDirectory');

    final zipFile = File.fromUri(zipFileUri);

    print('reading from file: $zipFile');

    try {
      await ZipFile.extractToDirectory(
        zipFile: zipFile,
        destinationDir: _destinationDirectory,
        onExtracting: (zipEntry, progress) {
          print('${zipEntry.name} \t $progress');
          return ExtractOperation.extract;
        },
      );
    } on PlatformException catch (e) {
      message = 'couldn\'t read from file';
      _importStatus.add(DataFileImportStatus.error);
      return;
    }

    final briefingJsonFile =
        File(_destinationDirectory.absolute.path + '/b.json');
    if (await briefingJsonFile.exists()) {
      //fileContent = await briefingJsonFile.readAsString();
      _b = Briefing.fromJson(jsonDecode(await briefingJsonFile.readAsString()));
      message =
          'Import ${_b.name} with ${_b.numberOfSlides} slides, started on ${_b.createdAt}';
      _importStatus.add(DataFileImportStatus.briefingReady);
    } else {
      message = 'no briefing information found in file';
      _importStatus.add(DataFileImportStatus.error);
    }

    print('extraction should be completed...');
  }

  Future<void> cancel() async {
    _importStatus.add(DataFileImportStatus.busy);
    await _destinationDirectory?.delete(recursive: true);
    _destinationDirectory = null;
    _importStatus.add(DataFileImportStatus.idle);
  }

  Future<void> import({@required Repository repository}) async {
    _importStatus.add(DataFileImportStatus.busy);

    final slidesJsonFile =
        File(_destinationDirectory.absolute.path + '/s.json');
    Iterable slidesIterable = jsonDecode(await slidesJsonFile.readAsString());
    List<Slide> slides = slidesIterable.map((e) => Slide.fromJson(e)).toList();
    Briefing briefing = _b;

    final newBriefing = await repository.createBriefing(
      briefing.name,
      creationDate: briefing.createdAt,
    );
    for (final slide in slides) {
      Slide newSlide = await repository.addSlideForBriefing(
          newBriefing.id, slide.type, slide.name, slide.content);
      newSlide.data = slide.data;
      newSlide.lastEdit = slide.lastEdit;
      await repository.updateSlideDataOf(newSlide);
    }

    cancel();
  }

  void dispose() {
    _importStatus.close();
  }
}
