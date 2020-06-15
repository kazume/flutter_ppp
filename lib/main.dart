import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ppp/app/syncfusion_license.dart';
import 'package:ppp/data/data_store.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/screens/base/base_app.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_core/core.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  //debugPaintSizeEnabled = true;
  //debugPaintLayerBordersEnabled = true;
  SyncfusionLicense.registerLicense(syncfusionLicenseKey);
  final dataStore = DataStore.withFile('ppp.db');

  // futures to wait for during splash
  final minimumSplashDelay = Future.delayed(Duration(milliseconds: 1500));

  Future.wait([
    minimumSplashDelay,
  ]).then(
    (results) => runApp(AppProviders(dataStore: dataStore)),
  );
}

class AppProviders extends StatelessWidget {
  final DataStore dataStore;

  AppProviders({@required this.dataStore});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<Repository>(
          create: (_) => Repository(dataStore: dataStore),
        ),
      ],
      child: BaseApp(),
    );
  }
}
