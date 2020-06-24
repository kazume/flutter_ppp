import 'package:flutter/widgets.dart';

class FadingRoute extends PageRouteBuilder {
  final Widget widget;

  FadingRoute({@required this.widget})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => widget,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        );
}
