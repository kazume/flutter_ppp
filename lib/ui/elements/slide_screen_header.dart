import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/constants.dart';

class SlideScreenHeader extends StatelessWidget {
  final String briefingName;
  final String subtitle;
  final String editHint;

  SlideScreenHeader({
    @required this.briefingName,
    this.subtitle = '',
    this.editHint = '',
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
              fontSize: oswaldStandardFontSize,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                subtitle ?? '',
                style: GoogleFonts.oswald(
                  fontWeight: FontWeight.w200,
                  fontSize: 20.0,
                ),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    editHint != null && editHint != '' ? 'EDIT' : '',
                    style: GoogleFonts.oswald(
                      fontSize: 12.0,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    editHint,
                    style: GoogleFonts.roboto(fontSize: 11.0),
                  ),
                ],
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 0.0, bottom: 12.0),
            child: Divider(
              color: ColorPalette.secondaryTextColor,
            ),
          ),
        ],
      ),
    );
  }
}
