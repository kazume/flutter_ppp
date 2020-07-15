import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/screens/home/home_screen.dart';
import 'package:ppp/ui/system_ui_overlay_specifications.dart';

class PppApp extends StatefulWidget {
  @override
  _PppAppState createState() => _PppAppState();
}

class _PppAppState extends State<PppApp> with WidgetsBindingObserver {
  SystemUIOverlaySpecifications _specs =
      SystemUIOverlaySpecifications.transparentLight().copyWith(
    systemNavigationBarColor: Colors.black,
    systemNavigationBarIconBrightness: Brightness.light,
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  Widget build(BuildContext context) {
    _specs?.apply();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PPP',
      theme: ThemeData(
        primaryColor: ColorPalette.primaryColor,
        accentColor: ColorPalette.accentColor,
        scaffoldBackgroundColor: ColorPalette.primaryScaffoldBackgroundColor,
        //textSelectionColor: blue[300],
        //textSelectionHandleColor: blue[700],
        cupertinoOverrideTheme: CupertinoThemeData(
          primaryColor: ColorPalette.accentColor,
        ),
        cursorColor: ColorPalette.accentColor,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      localizationsDelegates: [
        I18nDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        DefaultCupertinoLocalizations.delegate,
      ],
      supportedLocales: I18nDelegate.supportedLocals,
      home: HomeScreen(),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _specs?.apply();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _specs?.apply();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
