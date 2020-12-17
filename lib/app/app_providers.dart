import 'package:flutter/material.dart';
import 'package:ppp/app/ppp_app.dart';
import 'package:ppp/data/moor_db/moor_data_store.dart';
import 'package:ppp/data/repository.dart';
import 'package:provider/provider.dart';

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