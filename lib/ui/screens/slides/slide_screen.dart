import 'package:flutter/material.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/widgets/colored_safe_area.dart';

class SlideScreen extends StatelessWidget {
  final Widget child;

  const SlideScreen({Key key, @required this.child}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ColoredSafeArea(
      topColor: ColorPalette.primaryColor,
      child: Scaffold(
        body: child,
      ),
    );
  }
}
