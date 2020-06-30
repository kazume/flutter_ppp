import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/ui/colors.dart';

class SlideScreenHeader extends StatelessWidget {
  final String briefingName;
  final String subtitle;
  final String editActions;

  SlideScreenHeader({
    @required this.briefingName,
    this.subtitle = '',
    this.editActions = '',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            briefingName?.toUpperCase() ?? '',
            style: GoogleFonts.oswald(
              fontWeight: FontWeight.w500,
              fontSize: 16.0,
            ),
          ),
          Text(
            subtitle ?? '',
            style: GoogleFonts.oswald(
              fontWeight: FontWeight.w200,
              fontSize: 20.0,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 12.0, bottom: 24.0),
            child: Divider(
              color: ColorPalette.secondaryTextColor,
            ),
          ),
        ],
      ),
    );
  }
}