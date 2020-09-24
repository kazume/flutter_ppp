import 'package:flutter/material.dart';

class DebugContainer extends StatelessWidget {
  final Color color;
  final Widget child;

  DebugContainer({
    this.color = Colors.black26,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: color)),
      child: child,
    );
  }
}
