import 'package:flutter/material.dart';

class ColoredSafeArea extends StatelessWidget {
  final Widget child;
  final Color topColor;
  final Color bottomColor;
  final bool _top;
  final bool _bottom;

  ColoredSafeArea({
    @required this.child,
    this.topColor,
    this.bottomColor,
  })  : _top = topColor != null,
        _bottom = bottomColor != null;

  @override
  Widget build(BuildContext context) {
    return _buildTop(
      child: _buildBottom(child: child),
    );
  }

  Widget _buildTop({@required Widget child}) {
    if (_top) {
      return Container(
        color: topColor,
        child: SafeArea(
          bottom: false,
          child: child,
        ),
      );
    } else {
      return child;
    }
  }

  Widget _buildBottom({@required Widget child}) {
    if (_bottom) {
      return Container(
        color: bottomColor,
        child: SafeArea(
          top: false,
          child: child,
        ),
      );
    } else {
      return child;
    }
  }
}
