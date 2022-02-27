import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/styles.dart';

class SlideScreenHeader extends StatelessWidget {
  final String briefingName;
  final String subtitle;
  final String editHint;

  SlideScreenHeader({
    required this.briefingName,
    this.subtitle = '',
    this.editHint = '',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            briefingName.toUpperCase(),
            style: GoogleFonts.oswald(
              fontWeight: FontWeight.w500,
              fontSize: oswaldStandardFontSize,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                subtitle,
                style: GoogleFonts.oswald(
                  fontWeight: FontWeight.w200,
                  fontSize: 20.0,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    editHint != '' ? I18n.of(context).buttonTextEdit : '',
                    style: GoogleFonts.oswald(
                      fontSize: 12.0,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    editHint,
                    style: editHintTextStyle,
                  ),
                ],
              )
            ],
          ),
          VerticalSpacer(10.0),
          Divider(
            height: 3,
            color: ColorPalette.secondaryTextColor,
          ),
        ],
      ),
    );
  }
}
