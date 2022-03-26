import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/colored_safe_area.dart';
import 'package:ppp/ui/common/screen_dimensions.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/ppp_buttons.dart';

const smallNumberOfCardsInRow = 3;
const mediumNumberOfCardsInRow = 3;
const largeNumberOfCardsInRow = 6;
const crossAxisPadding = 25.0;
const iconPadding = 16.0;

class AddPersonaScreen extends StatelessWidget {
  final personaIcons = [
    PppIcons.personas_01,
    PppIcons.personas_02,
    PppIcons.personas_03,
    PppIcons.personas_04,
    PppIcons.personas_05,
    PppIcons.personas_06,
    PppIcons.personas_07,
    PppIcons.personas_08,
    PppIcons.personas_09,
    PppIcons.personas_10,
    PppIcons.personas_11,
    PppIcons.personas_12,
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredSafeArea(
      bottomColor: ColorPalette.primaryColor,
      child: Theme(
        data: Theme.of(context).copyWith(scaffoldBackgroundColor: Colors.white),
        child: Scaffold(
          appBar: PppAppBar(showLeading: true),
          body: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: kHorizontalContentPadding,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      I18n.of(context).addPersonaScreenTitle.toUpperCase(),
                      style: GoogleFonts.oswald(
                        fontSize: 26.0,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    VerticalSpacer(8.0),
                    Text(
                      I18n.of(context).addPersonaScreenSubtitle.toLowerCase(),
                      style: GoogleFonts.roboto(
                        fontSize: 11.0,
                      ),
                    ),
                  ],
                ),
                VerticalSpacer(18.0),
                _buildPersonas(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPersonas(BuildContext context) {
    int numberOfCardsInRow;
    final screenDimWidth = ScreenDimensions.width(context);
    switch(screenDimWidth) {
      case ScreenDimensionWidth.SMALL:
        numberOfCardsInRow = smallNumberOfCardsInRow;
        break;
      case ScreenDimensionWidth.MEDIUM:
        numberOfCardsInRow = mediumNumberOfCardsInRow;
        break;
      case ScreenDimensionWidth.LARGE:
        numberOfCardsInRow = largeNumberOfCardsInRow;
        break;
    }
    final iconSize = (MediaQuery.of(context).size.width -
            2 * kHorizontalContentPadding -
            3 * crossAxisPadding) /
        numberOfCardsInRow;
    return Expanded(
      child: GridView.count(
        crossAxisCount: numberOfCardsInRow,
        children: personaIcons
            .map((iconData) => _buildAvatar(context, iconData, iconSize))
            .toList(),
        childAspectRatio: 0.75,
        mainAxisSpacing: 15.0,
        crossAxisSpacing: crossAxisPadding,
      ),
    );
  }

  Widget _buildAvatar(
    BuildContext context,
    IconData iconData,
    double iconSize,
  ) {
    return AvatarIconButton(
      buttonSize: iconSize,
      fitIcon: true,
      iconPadding: 24.0,
      iconData: iconData,
      iconSize: iconSize,
      onPressed: () => Navigator.of(context).pop(iconData),
    );
  }
}
