import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/data/management/data_file_import.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/extensions.dart';

class PppConfirmationDialog {
  final String title;
  final String contentText;
  final String negativeButtonText;
  final String positiveButtonText;

  PppConfirmationDialog({
    @required this.title,
    @required this.negativeButtonText,
    @required this.positiveButtonText,
    this.contentText = '',
  });

  Future<bool> show(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            title,
            style: GoogleFonts.roboto(
              textStyle: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          content: Theme(
            data: Theme.of(context).copyWith(primaryColor: Colors.black26),
            child: Text(contentText),
          ),
          actions: [
            FlatButton(
              child: Text(
                negativeButtonText,
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: ColorPalette.secondaryTextColor,
                    fontSize: robotoStandardFontSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              onPressed: () => Navigator.of(context).pop(false),
            ),
            FlatButton(
              child: Text(
                positiveButtonText,
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: ColorPalette.accentColor,
                    fontSize: robotoStandardFontSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              onPressed: () => Navigator.of(context).pop(true),
            ),
          ],
        );
      },
    );
  }
}

class PppEntryDialog {
  final String title;
  final String currentValue;
  final String hint;
  final String negativeButtonText;
  final String positiveButtonText;

  PppEntryDialog({
    @required this.title,
    @required this.negativeButtonText,
    @required this.positiveButtonText,
    this.currentValue = '',
    this.hint = '',
  });

  Future<String> show(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) {
        final controller = TextEditingController(text: currentValue);
        final focusNode = FocusNode();
        focusNode.selectAllOnFocus(controller);
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: pppDialogShape,
              title: Text(
                title,
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              content: Theme(
                data: Theme.of(context).copyWith(primaryColor: Colors.black26),
                child: TextField(
                  focusNode: focusNode,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: hint,
                  ),
                  textCapitalization: TextCapitalization.characters,
                  style: GoogleFonts.oswald(
                    textStyle: TextStyle(
                      fontSize: oswaldStandardFontSize,
                    ),
                  ),
                  controller: controller,
                  autofocus: true,
                ),
              ),
              actions: [
                FlatButton(
                  child: Text(
                    negativeButtonText,
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: ColorPalette.secondaryTextColor,
                        fontSize: robotoStandardFontSize,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                FlatButton(
                  child: Text(
                    positiveButtonText,
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: controller.text.isNotEmpty
                            ? ColorPalette.accentColor
                            : Theme.of(context).disabledColor,
                        fontSize: robotoStandardFontSize,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  onPressed: controller.text.isNotEmpty
                      ? () => Navigator.of(context).pop(controller.text)
                      : null,
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class PppImportDialog {
  final Stream<DataFileImportEvent> importEvents;
  final AsyncCallback onImport;
  final AsyncCallback onCancel;

  PppImportDialog({
    @required this.importEvents,
    @required this.onImport,
    @required this.onCancel,
  });

  Future<void> show(BuildContext context) async {
    return await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return SimpleDialog(
          children: [
            Text('import...', style: TextStyle(fontSize: 24.0)),
            Divider(),
            StreamBuilder<DataFileImportEvent>(
                stream: importEvents,
                builder: (context, snapshot) {
                  if (snapshot.hasData &&
                      snapshot.data.status ==
                          DataFileImportStatus.infoAvailable) {
                    final briefing = snapshot.data.briefing;
                    if (briefing != null) {
                      return Text(
                          "Import briefing on ${briefing.name}, containing ${briefing.numberOfSlides} slides?");
                    } else {
                      return Text('ERROR', style: TextStyle(color: Colors.red));
                    }
                  }

                  return Center(child: CircularProgressIndicator());
                }),
            // Divider(),
            // Text(theUrl),
            Divider(),
            StreamBuilder<DataFileImportEvent>(
                stream: importEvents,
                builder: (context, snapshot) {
                  if (snapshot.hasData &&
                      snapshot.data.status ==
                          DataFileImportStatus.infoAvailable) {
                    final briefing = snapshot.data.briefing;
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        MaterialButton(
                            child: Text('Cancel'),
                            onPressed: () async {
                              await onCancel();
                              Navigator.pop(context);
                            }),
                        MaterialButton(
                            child: Text('Import',
                                style: (briefing == null)
                                    ? TextStyle(color: Colors.grey)
                                    : TextStyle()),
                            onPressed: (briefing == null)
                                ? null
                                : () async {
                                    await onImport();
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
        );
      },
    );
  }
}
