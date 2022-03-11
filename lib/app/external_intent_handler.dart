import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ppp/data/management/data_file_import.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/elements/ppp_dialogs.dart';
import 'package:provider/provider.dart';

class ExternalIntentHandler extends StatefulWidget {
  final Widget child;

  const ExternalIntentHandler({Key? key, required this.child})
      : super(key: key);

  @override
  _ExternalIntentHandlerState createState() => _ExternalIntentHandlerState();
}

class _ExternalIntentHandlerState extends State<ExternalIntentHandler> {
  static final openUrlEventChannelName = 'com.widgetworkshop.ppp/openUrlEvents';
  final openUrlEvents = EventChannel(openUrlEventChannelName);

  final _dataFileImportBloc = DataFileImportBloc();
  late Repository _repository;

  @override
  void initState() {
    super.initState();
    _repository = Provider.of<Repository>(context, listen: false);

    _receivedStream =
        _dataFileImportBloc.intentReceived.listen(_newEventListener);
    _platformStream = openUrlEvents
        .receiveBroadcastStream()
        .listen((event) => _dataFileImportBloc.processIncoming(
              event,
              context: context,
            ));
  }

  StreamSubscription? _platformStream;
  StreamSubscription? _receivedStream;
  void _newEventListener(bool trigger) {
    if (trigger) {
      final dialog = PppImportDialog(
        importEvents: _dataFileImportBloc.importStatus,
        onImport: () async =>
            await _dataFileImportBloc.import(repository: _repository),
        onCancel: () async => await _dataFileImportBloc.cancel(),
      );
      dialog.show(context);
    }
  }

  @override
  void dispose() {
    _platformStream?.cancel();
    _receivedStream?.cancel();
    //_dataFileImportBloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
