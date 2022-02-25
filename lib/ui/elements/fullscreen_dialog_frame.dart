import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/colored_safe_area.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';

class FullscreenDialogFrame extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? content;

  FullscreenDialogFrame({
    required this.title,
    this.subtitle = '',
    this.content,
  });

  @override
  Widget build(BuildContext context) {
    return ColoredSafeArea(
      topColor: Colors.white,
      bottomColor: Colors.white,
      child: Theme(
        data: Theme.of(context).copyWith(
          scaffoldBackgroundColor:
              ColorPalette.fullscreenDialogScaffoldBackgroundColor,
        ),
        child: Scaffold(
          appBar: PppAppBar(
            showLeading: true,
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kHorizontalContentPadding,
                ),
                child: Text(
                  title.toUpperCase(),
                  style: GoogleFonts.oswald(
                    fontWeight: FontWeight.w500,
                    fontSize: 26.0,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kHorizontalContentPadding,
                ),
                child: Text(
                  subtitle.toLowerCase(),
                  style: GoogleFonts.roboto(fontSize: 12.0),
                ),
              ),
              VerticalSpacer(24.0),
              Expanded(child: content ?? Container()),
            ],
          ),
        ),
      ),
    );
  }
}
