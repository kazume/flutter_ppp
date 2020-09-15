import 'package:flutter/material.dart';

class DottedHorizontalLine extends StatelessWidget {
  final double height;
  final double dashWidth;
  final Color color;

  const DottedHorizontalLine({
    this.height = 1.0,
    this.dashWidth = 5.0,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final width = constraints.constrainWidth();
        final dashHeight = height;
        final dashCount = (width / (dashWidth * 2)).floor();
        return Container(
          width: width,
          height: height,
          child: Flex(
            children: List.generate(dashCount, (_) {
              return SizedBox(
                width: dashWidth,
                height: dashHeight,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: color),
                ),
              );
            }),
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            direction: Axis.horizontal,
          ),
        );
      },
    );
  }
}

class DottedVerticalLine extends StatelessWidget {
  final double width;
  final Color color;

  const DottedVerticalLine({
    this.width = 1.0,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final height = constraints.constrainHeight();
        print('height = $height');
        final dashWidth = width;
        final dashHeight = 2.0;
        final dashCount = (height / (2 * dashHeight)).floor();
        return Container(
          width: width,
          height: height,
          child: Flex(
            children: List.generate(dashCount, (_) {
              return SizedBox(
                width: dashWidth,
                height: dashHeight,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: color),
                ),
              );
            }),
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            direction: Axis.vertical,
          ),
        );
      },
    );
  }
}
