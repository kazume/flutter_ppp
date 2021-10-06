import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/ui/colors.dart';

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
                style: GoogleFonts.roboto(
                  color: ColorPalette.snackBarContentTextColor,
                ),
              ),
              GestureDetector(
                onTap: onTap,
                child: Text(
                  buttonText?.toUpperCase() ?? 'missing',
                  style: GoogleFonts.roboto(
                    color: ColorPalette.snackBarButtonTextColor,
                  ),
                ),
              ),
            ],
          ),
          backgroundColor: ColorPalette.snackBarBackgroundColor,
          behavior: SnackBarBehavior.floating,
        );
}
