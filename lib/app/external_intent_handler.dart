import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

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

    openUrlEvents.receiveBroadcastStream().listen((event) {
      final String theUrl = event;
      print('received URL: "$theUrl"');

      // TODO: ui part needs to be pimped by [ez]
      showDialog(
          context: context,
          builder: (buildContext) {
            print('##');
            return SimpleDialog(
              children: [
                Text(theUrl),
                Divider(),
                Text('test me...'),
              ],
            );
          });
      print('.');
    }, onError: (error) {
      print('error from the UrlEvent: $error');
    }, onDone: () => print('UrlEvent Channel is DONE.'));
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
