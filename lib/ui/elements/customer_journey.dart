import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';

class CustomerJourney extends StatelessWidget {
  final List<String> titleList;
  final List<String> contentList;
  final double bubbleHeight;
  final double spaceBetweenBubbles;

  CustomerJourney({
    required this.titleList,
    required this.contentList,
    this.bubbleHeight = 150,
    this.spaceBetweenBubbles = 3.0,
  }) {
    assert(
      titleList.length == contentList.length,
      'Title and content lists need to be of same length',
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: bubbleHeight * titleList.length -
          ((bubbleHeight / 3) * (titleList.length - 1)) +
          spaceBetweenBubbles * (titleList.length),
      child: CustomMultiChildLayout(
        children: _getChildren(context),
        delegate: JourneyDelegate(
          overlap: bubbleHeight / 3,
          bubbles: _getChildren(context),
        ),
      ),
    );
  }

  List<Widget> _getChildren(BuildContext context) {
    final children = <Widget>[];
    titleList.asMap().forEach((index, element) {
      children.add(
        LayoutId(
          id: index,
          child: CustomerJourneyBubble(
            title: titleList[index],
            content: contentList[index],
            odd: index % 2 == 0,
          ),
        ),
      );
    });
    return children;
  }

  Widget _buildStack(BuildContext context) {
    final stackChildren = <Widget>[];
    titleList.asMap().forEach((index, element) {
      stackChildren.add(
        Positioned.fill(
          top: (bubbleHeight / 3 * 2 + spaceBetweenBubbles) * index,
          child: CustomerJourneyBubble(
            title: titleList[index],
            content: contentList[index],
            odd: index % 2 == 0,
          ),
        ),
      );
    });
    return Stack(children: stackChildren);
  }
}

class JourneyDelegate extends MultiChildLayoutDelegate {
  final double overlap;
  final List<Widget> bubbles;

  JourneyDelegate({
    required this.overlap,
    required this.bubbles,
  });

  @override
  void performLayout(Size size) {
    print('size = $size');
    print('bubbles = ${bubbles.length}');
    Size totalSize = Size.zero;
    bubbles.asMap().forEach(
      (index, element) {
        final childSize = Size.fromHeight(
          layoutChild(
                index,
                BoxConstraints.loose(size),
              ).height,
        );
        print('child size = $childSize');
        positionChild(
          index,
          Offset(0, totalSize.height * index),
        );
      },
    );
  }

  @override
  bool shouldRelayout(JourneyDelegate oldDelegate) {
    return true;
  }
}

class CustomerJourneyBubble extends StatelessWidget {
  final bool odd;
  final double height;
  final double width;
  final double space;
  final String title;
  final String content;

  CustomerJourneyBubble({
    this.odd = true,
    this.height = 150.0,
    this.width = double.maxFinite,
    this.space = 3.0,
    this.title = 'Title',
    this.content = 'content',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          constraints: BoxConstraints(minHeight: height * 2 / 3),
          width: width,
          decoration: BoxDecoration(
            //border: Border.all(color: Colors.black),
            color: odd
                ? ColorPalette.evenBackgroundColor
                : ColorPalette.screenBackgroundColor,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(height / 3),
              topLeft: Radius.circular(height / 3),
              bottomLeft: Radius.circular(odd ? 0.0 : height / 3),
              bottomRight: Radius.circular(odd ? height / 3 : 0.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: height / 3,
              vertical: 12.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title.toUpperCase(),
                  style: GoogleFonts.oswald(
                    fontWeight: FontWeight.w500,
                    fontSize: oswaldStandardFontSize,
                  ),
                ),
                VerticalSpacer(4.0),
                Text(
                  content,
                  style: GoogleFonts.roboto(fontSize: robotoStandardFontSize),
                  //maxLines: 3,
                  //overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
        Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                //border: Border.all(color: Colors.green),
                color: odd
                    ? ColorPalette.evenBackgroundColor
                    : ColorPalette.screenBackgroundColor,
              ),
              height: height / 3,
              width: width,
            ),
            Container(
              height: height / 3 + space,
              width: width,
              decoration: BoxDecoration(
                //border: Border.all(color: Colors.red),
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(odd ? 0.0 : height / 3),
                  bottomRight: Radius.circular(0.0),
                  topLeft: Radius.circular(odd ? height / 3 : 0.0),
                  bottomLeft: Radius.circular(0.0),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
