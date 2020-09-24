import 'package:flutter/material.dart';

/// Show some Info for Debugging Purposes
class SimpleMessageScreen extends StatelessWidget {
  final String message;

  const SimpleMessageScreen(this.message);

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(message));
  }
}
