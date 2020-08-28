import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/extensions.dart';

class PppConfirmationDialog {
  final String title;
  final String contentText;
  final String negativeButtonText;
  final String positiveButtonText;

  PppConfirmationDialog({
    this.title = 'no title?',
    this.contentText = 'Forgot text?',
    this.negativeButtonText = 'CANCEL',
    this.positiveButtonText = 'GO',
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
            child: Text(contentText ?? 'error'),
          ),
          actions: [
            FlatButton(
              child: Text(
                negativeButtonText,
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: ColorPalette.secondaryTextColor,
                    fontSize: 14.0,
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
                    fontSize: 14.0,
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
    this.title = 'no title?',
    this.currentValue = '',
    this.hint = '',
    this.negativeButtonText = 'CANCEL',
    this.positiveButtonText = 'GO',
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
                      fontSize: 16.0,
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
                        fontSize: 14.0,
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
                        fontSize: 14.0,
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
