import 'package:flutter/material.dart';
import 'package:ppp/ui/colors.dart';

class PppDismissibleBackground extends StatelessWidget {
  final DismissDirection direction;

  PppDismissibleBackground({this.direction = DismissDirection.endToStart}) {
    assert(
      direction == DismissDirection.endToStart ||
          direction == DismissDirection.startToEnd,
      'Only DismissDirection.endToStart and DismissDirection.startToEnd are covered',
    );
  }

  @override
  Widget build(BuildContext context) {
    final alignment = direction == DismissDirection.startToEnd
        ? Alignment.centerRight
        : Alignment.centerLeft;
    return Container(
      color: ColorPalette.dismissibleBackgroundColor,
      child: Align(
        alignment: alignment,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Icon(
            Icons.delete,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
