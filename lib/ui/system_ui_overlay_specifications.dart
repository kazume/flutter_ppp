import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SystemUIOverlaySpecifications {
  final Color statusBarColor;
  final Brightness statusBarBrightness;
  final Brightness statusBarIconBrightness;
  final Color systemNavigationBarColor;
  final Brightness systemNavigationBarIconBrightness;

  SystemUIOverlaySpecifications({
    @required this.statusBarColor,
    @required this.statusBarBrightness,
    @required this.statusBarIconBrightness,
    @required this.systemNavigationBarColor,
    @required this.systemNavigationBarIconBrightness,
  });

  SystemUIOverlaySpecifications.transparentDark()
      : this.statusBarColor = Colors.transparent,
        this.statusBarBrightness = Brightness.dark,
        this.statusBarIconBrightness = Brightness.light,
        this.systemNavigationBarColor = Colors.transparent,
        this.systemNavigationBarIconBrightness = Brightness.light;

  SystemUIOverlaySpecifications.transparentLight()
      : this.statusBarColor = Colors.white.withOpacity(0.0),
        this.statusBarBrightness = Brightness.light,
        this.statusBarIconBrightness = Brightness.dark,
        this.systemNavigationBarColor = Colors.white.withOpacity(0.0),
        this.systemNavigationBarIconBrightness = Brightness.dark;

  SystemUIOverlaySpecifications copyWith({
    Color statusBarColor,
    Brightness statusBarBrightness,
    Brightness statusBarIconBrightness,
    Color systemNavigationBarColor,
    Brightness systemNavigationBarIconBrightness,
  }) {
    return SystemUIOverlaySpecifications(
      statusBarColor: statusBarColor ?? this.statusBarColor,
      statusBarBrightness: statusBarBrightness ?? this.statusBarBrightness,
      statusBarIconBrightness: statusBarIconBrightness ?? this.statusBarIconBrightness,
      systemNavigationBarColor: systemNavigationBarColor ?? this.systemNavigationBarColor,
      systemNavigationBarIconBrightness:
          systemNavigationBarIconBrightness ?? this.systemNavigationBarIconBrightness,
    );
  }

  void apply() {
    if (Platform.isAndroid) {
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: statusBarColor,
        statusBarIconBrightness: statusBarIconBrightness,
        systemNavigationBarColor: systemNavigationBarColor,
        systemNavigationBarIconBrightness: systemNavigationBarIconBrightness,
      ));
    } else if (Platform.isIOS) {
      SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarBrightness: statusBarBrightness,
      ));
    }
  }
}
