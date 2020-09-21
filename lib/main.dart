import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ppp/app/ppp_app.dart';
import 'package:ppp/app/syncfusion_license.dart';
import 'package:ppp/data/dropbox/dropbox.dart';
import 'package:ppp/data/moor_db/moor_data_store.dart';
import 'package:ppp/data/repository.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/core.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SyncfusionLicense.registerLicense(syncfusionLicenseKey);
  registerGoogleFontsLicenses();

  final dataStore =
      MoorDataStore.withFile('ppp.db', logSql: false, enableDiscard: true);

  // futures to wait for during splash
  final minimumSplashDelay = Future.delayed(Duration(milliseconds: 1500));

  Future.wait([
    minimumSplashDelay,
    // Dropbox.initDropbox(), //TODO: fix re-load/re-start troubles with init
  ]).then(
    (results) => runApp(AppProviders(dataStore: dataStore)),
  );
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

class AppProviders extends StatelessWidget {
  final MoorDataStore dataStore;

  AppProviders({@required this.dataStore});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<Repository>(
          create: (_) => Repository(dataStore: dataStore),
        ),
      ],
      child: PppApp(),
    );
  }
}
