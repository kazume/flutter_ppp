import 'package:flutter/material.dart';

const smallThreshold = 500.0;
const mediumThreshold = 1000.0;

enum ScreenDimensionWidth { SMALL, MEDIUM, LARGE }

class ScreenDimensions {
  ScreenDimensions._();

  static ScreenDimensionWidth width(BuildContext context) {
    if (_isSmallWidth(context)) return ScreenDimensionWidth.SMALL;
    if (_isMediumWidth(context)) return ScreenDimensionWidth.MEDIUM;
    return ScreenDimensionWidth.LARGE;
  }

  static bool _isMediumWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= smallThreshold && width < mediumThreshold;
  }

  static bool _isSmallWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width < smallThreshold;
  }
}
