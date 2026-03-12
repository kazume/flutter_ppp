import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:ppp/data/model/slide.dart';

class SlideDataConverter extends TypeConverter<SlideData, String> {
  const SlideDataConverter();

  @override
  SlideData fromSql(String fromDb) {
    return SlideData.fromJson(json.decode(fromDb));
  }

  @override
  String toSql(SlideData value) {
    return json.encode(value.toJson());
  }
}
