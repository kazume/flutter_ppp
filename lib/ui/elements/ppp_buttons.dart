import 'package:flutter/material.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/elements/bottom_bar_frame.dart';
import 'package:provider/provider.dart';

class AvatarIconButton extends StatelessWidget {
  final IconData iconData;
  final double iconSize;
  final double buttonSize;
  final Color backgroundColor;
  final Color iconColor;
  final bool fitIcon;
  final double iconPadding;
  final VoidCallback? onPressed;
  final ShapeBorder shape;

  AvatarIconButton({
    required this.iconData,
    required this.buttonSize,
    this.iconSize = 24.0,
    Color? backgroundColor,
    Color? iconColor,
    this.fitIcon = false,
    this.iconPadding = 8.0,
    this.onPressed,
    this.shape = const CircleBorder(),
  })  : this.backgroundColor =
            backgroundColor ?? ColorPalette.primaryScaffoldBackgroundColor,
        this.iconColor = iconColor ?? ColorPalette.primaryTextColor;

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      minWidth: buttonSize,
      height: buttonSize,
      padding: EdgeInsets.zero,
      elevation: 0.0,
      onPressed: onPressed,
      color: backgroundColor,
      textColor: iconColor,
      child: FittedBox(
        fit: BoxFit.fill,
        child: Icon(
          iconData,
          size: fitIcon ? buttonSize - iconPadding : iconSize,
        ),
      ),
      shape: shape,
    );
  }
}

class EmptyStateIconButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: GestureDetector(
        // TODO: cleaner alternative to providing BottomBarFrame?
        onTap: Provider.of<BottomBarFrame>(context).fabAction,
        child: Icon(
          Icons.help,
          size: MediaQuery.of(context).size.width / 5,
          color: ColorPalette.accentColor,
        ),
      ),
    );
  }
}
