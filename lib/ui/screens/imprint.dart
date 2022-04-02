import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/markdown_factory.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/fullscreen_dialog_frame.dart';
import 'package:ppp/ui/styles.dart';

class ImprintScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FullscreenDialogFrame(
      backgroundColor: ColorPalette.primaryScaffoldBackgroundColor,
      useCloseForLeading: false,
      content: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: kHorizontalContentPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'LEGAL & IMPRINT', // TODO: I18n
                style: GoogleFonts.oswald(
                  fontWeight: FontWeight.w500,
                  fontSize: 26.0,
                ),
              ),
              VerticalSpacer(24.0),
              MarkdownFactory.markdownBodyFromAssetFile(
                filePath: 'assets/markdown/imprint.txt',
                styleSheet: markdownStyleSheet,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
