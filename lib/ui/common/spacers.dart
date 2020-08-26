import 'package:flutter/material.dart';

class HorizontalSpacer extends StatelessWidget {
  final double spaceInPixels;

  HorizontalSpacer(this.spaceInPixels);

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: spaceInPixels);
  }
}

class VerticalSpacer extends StatelessWidget {
  final double spaceInPixels;

  VerticalSpacer(this.spaceInPixels);

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: spaceInPixels);
  }
}