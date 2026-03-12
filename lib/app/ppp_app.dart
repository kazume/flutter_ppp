import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:ppp/app/external_intent_handler.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/preferences.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/system_ui_overlay_specifications.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/screens/home.dart';
import 'package:ppp/ui/screens/onboarding.dart';

class PppApp extends StatefulWidget {
  @override
  _PppAppState createState() => _PppAppState();
}

class _PppAppState extends State<PppApp> with WidgetsBindingObserver {
  SystemUIOverlaySpecifications _specs = SystemUIOverlaySpecifications.transparentLight().copyWith(
    systemNavigationBarColor: Colors.black,
    systemNavigationBarIconBrightness: Brightness.light,
  );

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    _specs.apply();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: appName,
      theme: ThemeData.light(useMaterial3: false).copyWith(
        colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: ColorPalette.primaryColor,
              secondary: ColorPalette.accentColor,
              onPrimary: ColorPalette.primaryTextColor,
            ),
        textSelectionTheme: Theme.of(context).textSelectionTheme.copyWith(
              cursorColor: ColorPalette.accentColor,
              selectionColor: ColorPalette.accentColor.withOpacity(0.1),
              selectionHandleColor: ColorPalette.accentColor,
            ),
        scaffoldBackgroundColor: ColorPalette.primaryScaffoldBackgroundColor,
        cupertinoOverrideTheme: CupertinoThemeData(
          primaryColor: ColorPalette.accentColor,
        ),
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
      home: ExternalIntentHandler(
        child: FutureBuilder<bool>(
          future: Preferences().getOnboardingComplete(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return snapshot.data == true ? HomeScreen() : OnboardingScreen();
            }
            return Container();
          },
        ),
      ),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _specs.apply();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _specs.apply();
  }

  @override
  void dispose() {
    WidgetsBinding.instance!.removeObserver(this);
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance!.addObserver(this);
  }
}
