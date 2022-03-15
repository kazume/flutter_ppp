import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/data/management/data_file_import.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/extensions.dart';

class PppConfirmationDialog {
  final String title;
  final Widget? content;
  final String? negativeButtonText;
  final String? positiveButtonText;
  final VoidCallback? onNegativeButtonPressed;
  final VoidCallback? onPositiveButtonPressed;
  final bool barrierDismissible;

  PppConfirmationDialog({
    required this.title,
    this.negativeButtonText,
    this.positiveButtonText,
    this.onNegativeButtonPressed,
    this.onPositiveButtonPressed,
    this.content,
    this.barrierDismissible = true,
  });

  Future<bool?> show(BuildContext context) async {
    return await showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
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
            child: content ?? Container(height: 0.0),
          ),
          actions: [
            negativeButtonText != null ? TextButton(
              child: Text(
                negativeButtonText!,
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: ColorPalette.secondaryTextColor,
                    fontSize: robotoStandardFontSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              onPressed: onNegativeButtonPressed ??
                  () => Navigator.of(context).pop(false),
            ) : Container(),
            positiveButtonText != null ? TextButton(
              child: Text(
                positiveButtonText!,
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: ColorPalette.accentColor,
                    fontSize: robotoStandardFontSize,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              onPressed: onPositiveButtonPressed ??
                  () => Navigator.of(context).pop(true),
            ) : Container(),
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
    required this.title,
    required this.negativeButtonText,
    required this.positiveButtonText,
    this.currentValue = '',
    this.hint = '',
  });

  Future<String?> show(BuildContext context) async {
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
                    textStyle: TextStyle(fontSize: oswaldStandardFontSize),
                  ),
                  controller: controller,
                  autofocus: true,
                ),
              ),
              actions: [
                TextButton(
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
                TextButton(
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
    required this.importEvents,
    required this.onImport,
    required this.onCancel,
  });

  Future<void> show(BuildContext context) async {
    return await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StreamBuilder<DataFileImportEvent>(
          stream: importEvents,
          builder: (context, snapshot) {
            Widget child;
            bool showImport = false;
            switch (snapshot.data?.status) {
              case DataFileImportStatus.infoAvailable:
                final briefing = snapshot.data!.briefing!;
                final part1 = I18n.of(context).importBriefingMessagePart1;
                final part2 = I18n.of(context).importBriefingMessagePart2;
                final part3 = I18n.of(context).importBriefingMessagePart3;
                child = Text(
                  '$part1 \'${briefing.name}\' $part2 ${briefing.numberOfSlides} $part3',
                );
                showImport = true;
                break;
              case DataFileImportStatus.error:
                final error = snapshot.data!.errorMessage!;
                child = Text('${I18n.of(context).importBriefingError} $error');
                break;
              case null:
              case DataFileImportStatus.idle:
                child = Text('');
                break;
              default:
                // TODO: make sure dialog keeps it size
                child = SizedBox(
                  height: 42,
                  width: 42,
                  child: Center(
                    child: CircularProgressIndicator(
                      color: ColorPalette.accentColor,
                    ),
                  ),
                );
                break;
            }

            return AlertDialog(
              title: Text(
                I18n.of(context).importBriefingDialogTitle,
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    fontSize: 20.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              content: Theme(
                data: Theme.of(context).copyWith(primaryColor: Colors.black26),
                // make sure the size of the dialog remains the same for different childs
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: MediaQuery.of(context).size.width,
                    minHeight: 42.0,
                  ),
                  child: child,
                ),
              ),
              actions: [
                TextButton(
                  child: Text(
                    I18n.of(context).buttonTextCancel,
                    style: GoogleFonts.roboto(
                      textStyle: TextStyle(
                        color: ColorPalette.secondaryTextColor,
                        fontSize: robotoStandardFontSize,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  onPressed: () async {
                    await onCancel();
                    Navigator.pop(context);
                  },
                ),
                showImport
                    ? TextButton(
                        child: Text(
                          I18n.of(context).buttonTextImport,
                          style: GoogleFonts.roboto(
                            textStyle: TextStyle(
                              color: ColorPalette.accentColor,
                              fontSize: robotoStandardFontSize,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        onPressed: (snapshot.data?.status !=
                                DataFileImportStatus.infoAvailable)
                            ? null
                            : () async {
                                await onImport();
                                Navigator.pop(context);
                              },
                      )
                    : Container(),
              ],
            );
          },
        );
      },
    );
  }
}
