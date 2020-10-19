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
