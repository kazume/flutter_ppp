import 'package:flutter/material.dart';

class DebugContainer extends StatelessWidget {
  final Color borderColor;
  final Widget child;

  DebugContainer({
    this.child,
    this.borderColor = Colors.black,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: borderColor),
      ),
      child: child,
    );
  }
}
