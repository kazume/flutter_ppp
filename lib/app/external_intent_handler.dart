import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_archive/flutter_archive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:ppp/data/model/briefing.dart';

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

  @override
  void initState() {
    super.initState();

    openUrlEvents.receiveBroadcastStream().listen((event) async {
      final String theUrl = event;
      print('received URL: "$theUrl"');

      final tempDir = await getTemporaryDirectory();
      final destinationDirectory =
          Directory(tempDir.absolute.path + '/' + 'unzip_incoming');

      if (await destinationDirectory.exists()) {
        await destinationDirectory.delete(recursive: true);
      }
      await destinationDirectory.create();

      print('should extract to: $destinationDirectory');

      final zipFileUri = Uri.parse(theUrl);
      final zipFile = File.fromUri(zipFileUri);

      print('reading from file: $zipFile');

      await ZipFile.extractToDirectory(
        zipFile: zipFile,
        destinationDir: destinationDirectory,
        onExtracting: (zipEntry, progress) {
          print('${zipEntry.name} \t $progress');
          return ExtractOperation.extract;
        },
      );

      var fromTheFile = '-- no file found --';

      final briefingJsonFile =
          File(destinationDirectory.absolute.path + '/b.json');
      if (await briefingJsonFile.exists()) {
        //fileContent = await briefingJsonFile.readAsString();
        final b = Briefing.fromJson(
            jsonDecode(await briefingJsonFile.readAsString()));
        fromTheFile =
            'Import ${b.name} with ${b.numberOfSlides} slides, started on ${b.createdAt}';
      }

      print('extraction should be completed...');

      // TODO: ui part needs to be pimped by [ez]
      await showDialog(
          context: context,
          builder: (buildContext) {
            print('##');
            return SimpleDialog(
              children: [
                Divider(),
                Text(fromTheFile,
                    style: TextStyle(fontWeight: FontWeight.bold)),
                Divider(),
                Text(theUrl),
                Divider(),
                Text('test me...'),
              ],
            );
          });

      await destinationDirectory.delete(recursive: true);

      print('.');
    }, onError: (error) {
      print('error from the UrlEvent: $error');
    }, onDone: () => print('UrlEvent Channel is DONE.'));
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
