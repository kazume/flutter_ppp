import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ppp/ui/constants.dart';

class EmptySlideContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var screenHeightWithoutSafeArea = MediaQuery.of(context).size.height -
        MediaQuery.of(context).padding.top -
        -MediaQuery.of(context).padding.bottom;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: kHorizontalContentPadding),
      child: SizedBox(
        height: screenHeightWithoutSafeArea -
            kBottomNavigationBarHeight -
            kToolbarHeight -
            300.0,
        child: Column(
          children: [
            Expanded(child: Container()),
            SvgPicture.asset('assets/svg/empty_chair.svg'),
            Expanded(child: Container()),
            SvgPicture.asset('assets/svg/empty_text.svg'),
          ],
        ),
      ),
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
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: SvgPicture.asset('assets/svg/type_arrow.svg'),
        ),
        Container(height: kBottomNavigationBarHeight),
      ],
    );
  }
}
