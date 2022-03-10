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

    _dataFileImportBloc.intentReceived.listen((trigger) {
      if (trigger) {
        final dialog = PppImportDialog(
          importEvents: _dataFileImportBloc.importStatus,
          onImport: () async =>
              await _dataFileImportBloc.import(repository: _repository),
          onCancel: () async => await _dataFileImportBloc.cancel(),
        );
        dialog.show(context);
      }
    });

    openUrlEvents
        .receiveBroadcastStream()
        .listen((event) => _dataFileImportBloc.processIncoming(
              event,
              context: context,
            ));
  }

  @override
  void dispose() {
    _dataFileImportBloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
