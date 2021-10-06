import 'package:flutter/material.dart';

class ErrorContainer extends StatelessWidget {
  final String errorMessage;

  ErrorContainer([this.errorMessage = 'unspecified error']);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.red[900]!,
              width: 3.0,
            ),
          ),
        ),
        Align(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(errorMessage),
          ),
        )
      ],
    );
  }
}
