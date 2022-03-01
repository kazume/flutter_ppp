import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/constants.dart';

final editableRobotoStyle = GoogleFonts.roboto(
  fontSize: robotoStandardFontSize,
  color: ColorPalette.accentColor,
  height: 1.75,
);

final nonEditableRobotoStyle = GoogleFonts.roboto(
  fontSize: robotoStandardFontSize,
  height: 1.75,
);

final editHintTextStyle = GoogleFonts.roboto(fontSize: 11.0);

final snackBarTextStyle = GoogleFonts.roboto(
  color: ColorPalette.snackBarButtonTextColor,
);

final markdownStyleSheet = MarkdownStyleSheet(
  p: nonEditableRobotoStyle.copyWith(
    //fontSize: 16,
    height: 1.0,
  ),
  a: nonEditableRobotoStyle.copyWith(
    //fontSize: 16,
    height: 1.0,
    color: ColorPalette.primaryTextColor.withOpacity(0.7),
    decoration: TextDecoration.underline,
  ),
  textAlign: WrapAlignment.center,
);
