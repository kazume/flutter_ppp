import 'package:flutter/material.dart';
import 'package:ppp/ui/colors.dart';

class AvatarIconButton extends StatelessWidget {
  final IconData iconData;
  final double iconSize;
  final Color backgroundColor;
  final Color iconColor;
  final VoidCallback onPressed;

  AvatarIconButton({
    @required this.iconData,
    this.iconSize = 24.0,
    this.backgroundColor = ColorPalette.primaryScaffoldBackgroundColor,
    this.iconColor = ColorPalette.primaryTextColor,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      elevation: 0.0,
      onPressed: onPressed,
      color: backgroundColor,
      textColor: iconColor,
      child: FittedBox(
        child: Icon(
          iconData,
          size: iconSize,
        ),
      ),
      shape: CircleBorder(),
    );
  }
}
