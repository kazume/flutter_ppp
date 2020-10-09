import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:ppp/app/i18n.dart';

class PppKeyboardAction extends KeyboardActionsItem {
  final FocusNode focusNode;

  PppKeyboardAction({
    @required BuildContext context,
    @required this.focusNode,
  }) : super(
          displayArrows: false,
          focusNode: focusNode,
          toolbarButtons: [
            (node) {
              return FlatButton(
                onPressed: () => node.unfocus(),
                child: Text(
                  I18n.of(context).keyboardDoneButtonText,
                  style: GoogleFonts.roboto(
                    fontSize: 15.0,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              );
            }
          ],
        );
}
