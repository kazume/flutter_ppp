import 'package:flutter/material.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/fullscreen_dialog_frame.dart';

class ImprintScreen extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return FullscreenDialogFrame(
      content: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: kHorizontalContentPadding),
          child: Container(),
        ),
      ),
    );
  }
}