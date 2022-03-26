import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ppp/ui/constants.dart';

class EmptySlideContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final estimatedPictureHeight = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final offset = math.max(0.0, (screenHeight / 2) - (estimatedPictureHeight / 2) - 150);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: kHorizontalContentPadding,
        vertical: offset,
      ),
      child: SvgPicture.asset('assets/svg/empty_slide.svg'),
    );
  }
}

class EmptyBriefingContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Container()),
        Padding(
          padding: EdgeInsets.only(
            left: kHorizontalContentPadding,
            right: kHorizontalContentPadding,
          ),
          child: SvgPicture.asset('assets/svg/lady.svg'),
        ),
        Expanded(child: Container()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: SvgPicture.asset('assets/svg/type_arrow.svg'),
        ),
        Container(height: kBottomNavigationBarHeight),
      ],
    );
  }
}
