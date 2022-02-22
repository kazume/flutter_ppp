import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ppp/ui/colors.dart';

class SummaryWidget extends StatelessWidget {
  final String semanticsLabel;
  final String assetPath;
  final VoidCallback onTap;

  SummaryWidget({
    required this.semanticsLabel,
    required this.assetPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: ColorPalette.evenBackgroundColor,
        child: SvgPicture.asset(
          assetPath,
          semanticsLabel: semanticsLabel,
        ),
      ),
    );
  }
}
