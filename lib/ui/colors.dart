import 'package:flutter/material.dart';

class ColorPalette {
  // general colors
  static const iosKeyboardColor = Color.fromRGBO(214, 215, 218, 1.0);
  static const primaryColor = Colors.white;
  static const primaryScaffoldBackgroundColor = Color(0xFFF1F0EE);
  static const secondaryScaffoldBackgroundColor = Colors.white;
  static const fullscreenDialogScaffoldBackgroundColor = Colors.white;
  static const primaryTextColor = Color(0xFF171717);
  static const secondaryTextColor = Color(0xFF2E2B2C);
  static const accentColor = Color(0xFFD95B23);
  static const dismissibleBackgroundColor = Color(0xFFD91111);
  static Color editableHintColor = accentColor.withOpacity(0.6);
  static const dividerColor = Colors.black26;
  static const alternateRowTextColor = Color(0xFF78645E);
  static const snackBarBackgroundColor = Colors.black54;
  static const snackBarContentTextColor = primaryScaffoldBackgroundColor;
  static const snackBarButtonTextColor = primaryScaffoldBackgroundColor;

  // bottom bar colors
  static const primaryBottomBarColor = Color(0xFFFFFFFF);
  static const primaryBottomBarIconColor = Color(0xFFB9B0A2);
  static const secondaryBottomBarColor = Color(0xFFD3C5B5);
  static const secondaryBottomBarIconColor = Color(0xFF2E2B2C);

  //fab colors
  static const homeScreenFabColor = Color(0xFFFFFFFF);
  static const homeScreenFabIconColor = Color(0xFF2E2B2C);
  static const briefingScreenFabColor = accentColor;//Color(0xFFB9B0A2);
  static const editScreenFabColor = Color(0xFF849D7D);

  // home screen colors
  static const screenBackgroundColor = Color(0xFFF1F0EE);
  static const oddBackgroundColor = Color(0xFFD3C5B5);
  static const evenBackgroundColor = Color(0xFFEEEAE4);

  // mvp colors
  static const oddItemColor = Color(0xFFA0A09E);
  static const evenItemColor = Color(0xFF2E2B2C);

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

  static const oldChartColors = [
    Color(0xFFBB5435),
    Color(0xFFFD9937),
    Color(0xFF849D7D),
    Color(0xFF586754),
    Color(0xFF668482),
    Color(0xFF456967),
    Color(0xFFD39A33),
    Color(0xFFE67E22),
    Color(0xFF72866B),
    Color(0xFF1F4844),
    Color(0xFF79390D),
  ];
}
