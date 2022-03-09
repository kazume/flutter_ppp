import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ppp/app/app_providers.dart';
import 'package:ppp/app/app_settings.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/moor_db/moor_data_store.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  registerGoogleFontsLicenses();
  final dataStore = MoorDataStore.withFile(
    'ppp.db',
    logSql: false,
    enableDiscard: true,
  );

  AppSettings().availableSlideTypes = SlideType.values;

  // AppSettings()
  //     .initAppColors()
  //     .then((value) =>
  runApp(AppProviders(dataStore: dataStore))
      // )
      ;
}

void registerGoogleFontsLicenses() {
  LicenseRegistry.addLicense(() async* {
    final license = await rootBundle.loadString('assets/google_fonts/OFL.txt');
    yield LicenseEntryWithLineBreaks(['google_fonts'], license);
  });
  LicenseRegistry.addLicense(() async* {
    final license =
        await rootBundle.loadString('assets/google_fonts/LICENSE.txt');
    yield LicenseEntryWithLineBreaks(['google_fonts'], license);
  });
}
