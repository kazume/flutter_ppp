import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';

const kMinBubbleHeight = 150.0;
const kSpaceBetweenBubbles = 3.0;

class CustomerJourney extends StatelessWidget {
  final List<String> titleList;
  final List<String?> contentList;
  final double minBubbleHeight;
  final double spaceBetweenBubbles;

  CustomerJourney({
    required this.titleList,
    required this.contentList,
    this.minBubbleHeight = kMinBubbleHeight,
    this.spaceBetweenBubbles = kSpaceBetweenBubbles,
  }) {
    assert(
      titleList.length == contentList.length,
      'Title and content lists need to be of same length',
    );
  }

  @override
  Widget build(BuildContext context) {
    return JourneyLayout(
      children: _getChildren(),
      overlap: minBubbleHeight / 3,
    );
  }

  List<Widget> _getChildren() {
    final children = <Widget>[];
    titleList.asMap().forEach((index, element) {
      children.add(
        CustomerJourneyBubble(
          title: titleList[index],
          content: contentList[index] ?? '',
          odd: index % 2 == 0,
          spaceBetweenBubbles: spaceBetweenBubbles,
          minHeight: minBubbleHeight,
        ),
      );
    });
    return children;
  }
}

class JourneyLayout extends MultiChildRenderObjectWidget {
  final double overlap;

  JourneyLayout({
    required List<Widget> children,
    required this.overlap,
  }) : super(children: children);

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderJourney(overlap);
  }
}

mixin ContainerParentDataMixin<ChildType extends RenderObject> on ParentData {
  /// The previous sibling in the parent's child list.
  ChildType? previousSibling;

  /// The next sibling in the parent's child list.
  ChildType? nextSibling;
}

class RenderJourney extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _JourneyChild>,
        RenderBoxContainerDefaultsMixin<RenderBox, _JourneyChild> {
  final double overlap;

  RenderJourney(this.overlap);

  @override
  void setupParentData(covariant RenderObject child) {
    child.parentData = _JourneyChild();
  }

  @override
  void performLayout() {
    if (childCount == 0) {
      size = constraints.biggest;
      assert(size.isFinite);
      return;
    }

    double width = constraints.maxWidth;
    double height = 0;
    int counter = 0;
    RenderBox? child = firstChild;
    while (child != null) {
      final _JourneyChild childParentData = child.parentData as _JourneyChild;

      child.layout(BoxConstraints.tightFor(width: width), parentUsesSize: true);
      childParentData.offset = Offset(
        0,
        math.max((height - overlap * counter), 0),
      );

      final Size childSize = child.size;
      width = math.max(width, childSize.width);
      height += childSize.height;

      child = childParentData.nextSibling;
      counter++;
    }

    size = Size(width, height);
  }

  double _getIntrinsicHeight(double childSize(RenderBox child)) {
    double inflexibleSpace = 0.0;
    RenderBox? child = firstChild;
    while (child != null) {
      if (child == lastChild) break;
      inflexibleSpace += childSize(child);
      final FlexParentData childParentData = child.parentData as FlexParentData;
      child = childParentData.nextSibling;
    }
    return inflexibleSpace;
  }

  @override
  double computeMinIntrinsicHeight(double width) {
    return _getIntrinsicHeight(
      (RenderBox child) => child.getMinIntrinsicHeight(width),
    );
  }

  @override
  double computeMaxIntrinsicHeight(double width) {
    return _getIntrinsicHeight(
      (RenderBox child) => child.getMaxIntrinsicHeight(width),
    );
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    defaultPaint(context, offset);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    return defaultHitTestChildren(result, position: position);
  }
}

class _JourneyChild extends ContainerBoxParentData<RenderBox>
    with ContainerParentDataMixin<RenderBox> {}

class CustomerJourneyBubble extends StatelessWidget {
  final bool odd;
  final double minHeight;
  final double width;
  final double spaceBetweenBubbles;
  final String title;
  final String content;

  CustomerJourneyBubble({
    required this.odd,
    required this.minHeight,
    this.width = double.maxFinite,
    required this.spaceBetweenBubbles,
    this.title = 'Title',
    this.content = 'content',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          constraints: BoxConstraints(minHeight: minHeight * 2 / 3),
          width: width,
          decoration: BoxDecoration(
            color: odd
                ? ColorPalette.evenBackgroundColor
                : ColorPalette.screenBackgroundColor,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(minHeight / 3),
              topLeft: Radius.circular(minHeight / 3),
              bottomLeft: Radius.circular(odd ? 0.0 : minHeight / 3),
              bottomRight: Radius.circular(odd ? minHeight / 3 : 0.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: minHeight / 3,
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
                VerticalSpacer(4.0),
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
              height: minHeight / 3,
              width: width,
            ),
            Container(
              height: minHeight / 3 + spaceBetweenBubbles,
              width: width,
              decoration: BoxDecoration(
                //border: Border.all(color: Colors.red),
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(odd ? 0.0 : minHeight / 3),
                  bottomRight: Radius.circular(0.0),
                  topLeft: Radius.circular(odd ? minHeight / 3 : 0.0),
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
