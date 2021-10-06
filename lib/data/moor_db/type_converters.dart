import 'dart:convert';

import 'package:moor/moor.dart';
import 'package:ppp/data/model/slide.dart';

class SlideDataConverter extends TypeConverter<SlideData, String> {
  const SlideDataConverter();

  @override
  SlideData? mapToDart(String? fromDb) {
    if (fromDb == null) {
      return null;
    }
    return SlideData.fromJson(json.decode(fromDb));
  }

  @override
  String? mapToSql(SlideData? value) {
    if (value == null) {
      return null;
    }
    return json.encode(value.toJson());
  }
}
