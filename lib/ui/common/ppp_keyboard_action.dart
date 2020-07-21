import 'package:flutter/material.dart';
import 'package:keyboard_actions/keyboard_actions.dart';

class PppKeyboardAction extends KeyboardActionsItem {
  final FocusNode focusNode;

  PppKeyboardAction({@required this.focusNode})
      : super(
          focusNode: focusNode,
          toolbarButtons: [
            (node) {
              return FlatButton(
                onPressed: () => node.unfocus(),
                child: Text('OK'),
              );
            }
          ],
        );
}
