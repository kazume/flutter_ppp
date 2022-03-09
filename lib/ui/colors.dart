import 'package:flutter/material.dart';
import 'package:ppp/app/app_settings.dart';

class ColorPalette {
  // general colors
  static Color get iosKeyboardColor =>
      AppSettings().colors.iosKeyboardColor ??
      const Color.fromARGB(255, 214, 215, 218);
  static Color get primaryColor =>
      AppSettings().colors.primaryColor ?? Colors.white;
  static Color get primaryScaffoldBackgroundColor =>
      AppSettings().colors.primaryScaffoldBackgroundColor ?? Color(0xFFF1F0EE);
  static Color get secondaryScaffoldBackgroundColor =>
      AppSettings().colors.secondaryScaffoldBackgroundColor ?? Colors.white;
  static Color get fullscreenDialogScaffoldBackgroundColor =>
      AppSettings().colors.fullscreenDialogScaffoldBackgroundColor ??
      Colors.white;
  static Color get primaryTextColor =>
      AppSettings().colors.primaryTextColor ?? Color(0xFF171717);
  static Color get secondaryTextColor =>
      AppSettings().colors.secondaryTextColor ?? Color(0xFF2E2B2C);
  static Color get accentColor =>
      AppSettings().colors.accentColor ?? const Color(0xFFD95B23);
  static Color get dismissibleBackgroundColor =>
      AppSettings().colors.dismissibleBackgroundColor ?? Color(0xFFD91111);
  static Color editableHintColor = accentColor.withOpacity(0.6);
  static const dividerColor = Colors.black26;
  static Color get alternateRowTextColor =>
      AppSettings().colors.alternateRowTextColor ?? Color(0xFF78645E);
  static const snackBarBackgroundColor = Colors.black54;
  static Color get snackBarContentTextColor => primaryScaffoldBackgroundColor;
  static Color get snackBarButtonTextColor => primaryScaffoldBackgroundColor;

  // bottom bar colors
  static Color get primaryBottomBarColor =>
      AppSettings().colors.primaryBottomBarColor ?? Color(0xFFFFFFFF);
  static Color get primaryBottomBarIconColor =>
      AppSettings().colors.primaryBottomBarIconColor ?? Color(0xFFB9B0A2);
  static Color get secondaryBottomBarColor =>
      AppSettings().colors.secondaryBottomBarColor ?? Color(0xFFD3C5B5);
  static Color get secondaryBottomBarIconColor =>
      AppSettings().colors.secondaryBottomBarIconColor ?? Color(0xFF2E2B2C);

  //fab colors
  static Color get homeScreenFabColor =>
      AppSettings().colors.homeScreenFabColor ?? Color(0xFFFFFFFF);
  static Color get homeScreenFabIconColor =>
      AppSettings().colors.homeScreenFabIconColor ?? Color(0xFF2E2B2C);
  static Color get briefingScreenFabColor => accentColor; //Color(0xFFB9B0A2);
  static Color get editScreenFabColor =>
      AppSettings().colors.editScreenFabColor ?? Color(0xFF849D7D);

  // home screen colors
  static Color get screenBackgroundColor =>
      AppSettings().colors.screenBackgroundColor ?? Color(0xFFF1F0EE);
  static Color get oddBackgroundColor =>
      AppSettings().colors.oddBackgroundColor ?? Color(0xFFD3C5B5);
  static Color get evenBackgroundColor =>
      AppSettings().colors.evenBackgroundColor ?? Color(0xFFEEEAE4);

  // mvp colors
  static Color get oddItemColor =>
      AppSettings().colors.oddItemColor ?? Color(0xFFA0A09E);
  static Color get evenItemColor =>
      AppSettings().colors.evenItemColor ?? Color(0xFF2E2B2C);

  // chart color palette
  static const cheatSheet1 = Color(0xFFFD9937);
  static const cheatSheet2 = Color(0xFFBB5435);
  static const cheatSheet3 = Color(0xFF79390D);
  static const cheatSheet4 = Color(0xFF758F8E);
  static const cheatSheet5 = Color(0xFF456967);
  static const cheatSheet6 = Color(0xFF1F4844);
  static const cheatSheet7 = Color(0xFF849D7D);
  static const cheatSheet8 = Color(0xFF698A5E);
  static const cheatSheet9 = Color(0xFF586754);
  static const cheatSheet10 = Color(0xFFE67E22);
  static const cheatSheet11 = Color(0xFFAF7C20);

  static const chartColors = newChartColors; //[Color(0xFFFFE718)];

  static final funnelColors = [
    cheatSheet2,
    cheatSheet10,
    cheatSheet7,
    cheatSheet9,
    cheatSheet5,
    ...newChartColors
  ];

  static const newChartColors = [
    cheatSheet1,
    cheatSheet2,
    cheatSheet3,
    cheatSheet4,
    cheatSheet5,
    cheatSheet6,
    cheatSheet7,
    cheatSheet8,
    cheatSheet9,
    cheatSheet10,
    cheatSheet11,
  ];
}
