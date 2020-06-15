import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/screens/briefing_overview/briefing_overview_screen.dart';
import 'package:ppp/ui/system_ui_overlay_specifications.dart';

class BaseApp extends StatefulWidget {
  @override
  _BaseAppState createState() => _BaseAppState();
}

class _BaseAppState extends State<BaseApp> with WidgetsBindingObserver {
  final _specs = SystemUIOverlaySpecifications.transparentLight();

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
        scaffoldBackgroundColor: ColorPalette.scaffoldBackgroundColor,
        //textSelectionColor: blue[300],
        //textSelectionHandleColor: blue[700],
        cupertinoOverrideTheme: CupertinoThemeData(
          primaryColor: ColorPalette.accentColor,
        ),
        cursorColor: ColorPalette.accentColor,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: BriefingOverviewScreen(),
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
