import 'dart:core';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:ppp/ui/colors.dart';

class SummaryWidget extends StatelessWidget
    implements Comparable<SummaryWidget> {
  final String semanticsLabel;
  final String assetPath;
  final int sortOrder;
  final VoidCallback onTap;

  SummaryWidget({
    required this.semanticsLabel,
    required this.assetPath,
    required this.onTap,
    this.sortOrder = 0,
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

  @override
  int compareTo(SummaryWidget other) {
    return sortOrder - other.sortOrder;
  }
}
