import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';

class SummaryWidget extends StatelessWidget {
  final String title;
  final IconData iconData;
  final VoidCallback onTap;

  SummaryWidget({
    @required this.title,
    @required this.iconData,
    @required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: ColorPalette.evenBackgroundColor,
        child: Padding(
          // TODO: check margins
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 26.0),
          child: Align(
            alignment: Alignment.center,
            child: FittedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Text(
                    title?.toUpperCase() ?? 'title is null',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.oswald(
                      fontSize: oswaldStandardFontSize,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  VerticalSpacer(30.0),
                  Align(
                    alignment: Alignment.center,
                    child: Icon(
                      iconData,
                      color: ColorPalette.accentColor,
                      size: 54.0,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}