import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ppp/app/syncfusion_license.dart';
import 'package:ppp/data/data_store.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/screens/briefing_overview/briefing_overview_screen.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/core.dart';

void main() {
  SyncfusionLicense.registerLicense(syncfusionLicenseKey);
  runApp(AppProviders());
}

class AppProviders extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<Repository>(
          create: (_) => Repository(dataStore: DataStore.inMemory()),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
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
      ),
    );
  }
}
