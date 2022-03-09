import 'package:csv/csv.dart';
import 'package:csv/csv_settings_autodetection.dart';
import 'package:flutter/material.dart' show Color;
import 'package:flutter/services.dart' show rootBundle;
import 'package:ppp/data/model/slide.dart';

class AppSettings {
  List<SlideType> availableSlideTypes = [];

  AppSettings._();
  static final AppSettings _instance = AppSettings._();

  factory AppSettings() => _instance;

  final colors = AppColors();

  Future<void> initAppColors() async {
    final csv = await rootBundle.loadString('assets/colors.csv');
    final d = FirstOccurrenceSettingsDetector(eols: ['\r\n', '\n']);
    final rows = CsvToListConverter(csvSettingsDetector: d).convert(csv);
    if (rows.length > 1) {
      for (var i = 1; i < rows.length; i++) {
        final label = rows[i][0] as String;
        final val = rows[i][1];
        final value = (val is num) ? '$val' : val as String;

        final color = _colorFromString(value);
        switch (label) {
          case 'iosKeyboardColor':
            colors.iosKeyboardColor = color;
            break;
          case 'primaryColor':
            colors.primaryColor = color;
            break;
          case 'primaryScaffoldBackgroundColor':
            colors.primaryScaffoldBackgroundColor = color;
            break;
          case 'secondaryScaffoldBackgroundColor':
            colors.secondaryScaffoldBackgroundColor = color;
            break;
          case 'fullscreenDialogScaffoldBackgroundColor':
            colors.fullscreenDialogScaffoldBackgroundColor = color;
            break;
          case 'primaryTextColor':
            colors.primaryTextColor = color;
            break;
          case 'secondaryTextColor':
            colors.secondaryTextColor = color;
            break;
          case 'accentColor':
            colors.accentColor = color;
            break;
          case 'dismissibleBackgroundColor':
            colors.dismissibleBackgroundColor = color;
            break;
          case 'alternateRowTextColor':
            colors.alternateRowTextColor = color;
            break;
          case 'primaryBottomBarColor':
            colors.primaryBottomBarColor = color;
            break;
          case 'primaryBottomBarIconColor':
            colors.primaryBottomBarIconColor = color;
            break;
          case 'secondaryBottomBarColor':
            colors.secondaryBottomBarColor = color;
            break;
          case 'secondaryBottomBarIconColor':
            colors.secondaryBottomBarIconColor = color;
            break;
          case 'homeScreenFabColor':
            colors.homeScreenFabColor = color;
            break;
          case 'homeScreenFabIconColor':
            colors.homeScreenFabIconColor = color;
            break;
          case 'editScreenFabColor':
            colors.editScreenFabColor = color;
            break;
          case 'screenBackgroundColor':
            colors.screenBackgroundColor = color;
            break;
          case 'oddBackgroundColor':
            colors.oddBackgroundColor = color;
            break;
          case 'evenBackgroundColor':
            colors.evenBackgroundColor = color;
            break;
          case 'oddItemColor':
            colors.oddItemColor = color;
            break;
          case 'evenItemColor':
            colors.evenItemColor = color;
            break;
          default:
            break;
        }
      }
    }
  }

  Color _colorFromString(String s) {
    // print('color from $s');
    var col = (int.tryParse(s, radix: 16) ?? 0) | 0xff000000;
    // print('col = $col');
    return Color(col);
    // return Color.fromARGB(255, 28, 184, 158);
  }
}

class AppColors {
  Color? iosKeyboardColor;
  Color? primaryColor;
  Color? primaryScaffoldBackgroundColor;
  Color? secondaryScaffoldBackgroundColor;
  Color? fullscreenDialogScaffoldBackgroundColor;
  Color? primaryTextColor;
  Color? secondaryTextColor;
  Color? accentColor;
  Color? dismissibleBackgroundColor;
  Color? alternateRowTextColor;
  Color? primaryBottomBarColor;
  Color? primaryBottomBarIconColor;
  Color? secondaryBottomBarColor;
  Color? secondaryBottomBarIconColor;
  Color? homeScreenFabColor;
  Color? homeScreenFabIconColor;
  Color? editScreenFabColor;
  Color? screenBackgroundColor;
  Color? oddBackgroundColor;
  Color? evenBackgroundColor;
  Color? oddItemColor;
  Color? evenItemColor;
}
