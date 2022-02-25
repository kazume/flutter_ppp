import 'package:flutter/material.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/styles.dart';

class PppSnackBar extends SnackBar {
  final String? text;
  final String? buttonText;
  final VoidCallback? onTap;

  PppSnackBar({
    this.text,
    this.buttonText,
    this.onTap,
  }) : super(
          content: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                text ?? '',
                style: snackBarTextStyle,
              ),
              GestureDetector(
                onTap: onTap,
                child: Text(
                  buttonText?.toUpperCase() ?? 'missing',
                  style: snackBarTextStyle,
                ),
              ),
            ],
          ),
          backgroundColor: ColorPalette.snackBarBackgroundColor,
          behavior: SnackBarBehavior.floating,
        );
}
