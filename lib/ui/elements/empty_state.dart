import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ppp/ui/constants.dart';

class EmptySlideContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: kHorizontalContentPadding,
        vertical: 20.0,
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
