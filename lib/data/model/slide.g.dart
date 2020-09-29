// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slide.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Slide _$SlideFromJson(Map<String, dynamic> json) {
  return Slide(
    id: json['id'] as int,
    briefingId: json['briefingId'] as int,
    type: _$enumDecodeNullable(_$SlideTypeEnumMap, json['type']),
    name: json['name'] as String,
  )
    ..content = json['content'] as String
    ..data = json['data'] == null
        ? null
        : SlideData.fromJson(json['data'] as Map<String, dynamic>)
    ..lastEdit = json['lastEdit'] == null
        ? null
        : DateTime.parse(json['lastEdit'] as String)
    ..sortPosition = json['sortPosition'] as int;
}

Map<String, dynamic> _$SlideToJson(Slide instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);
  writeNotNull('briefingId', instance.briefingId);
  writeNotNull('type', _$SlideTypeEnumMap[instance.type]);
  writeNotNull('name', instance.name);
  writeNotNull('content', instance.content);
  writeNotNull('data', instance.data);
  writeNotNull('lastEdit', instance.lastEdit?.toIso8601String());
  writeNotNull('sortPosition', instance.sortPosition);
  return val;
}

T _$enumDecode<T>(
  Map<T, dynamic> enumValues,
  dynamic source, {
  T unknownValue,
}) {
  if (source == null) {
    throw ArgumentError('A value must be provided. Supported values: '
        '${enumValues.values.join(', ')}');
  }

  final value = enumValues.entries
      .singleWhere((e) => e.value == source, orElse: () => null)
      ?.key;

  if (value == null && unknownValue == null) {
    throw ArgumentError('`$source` is not one of the supported values: '
        '${enumValues.values.join(', ')}');
  }
  return value ?? unknownValue;
}

T _$enumDecodeNullable<T>(
  Map<T, dynamic> enumValues,
  dynamic source, {
  T unknownValue,
}) {
  if (source == null) {
    return null;
  }
  return _$enumDecode<T>(enumValues, source, unknownValue: unknownValue);
}

const _$SlideTypeEnumMap = {
  SlideType.Text: 'Text',
  SlideType.Chart: 'Chart',
  SlideType.Checklist: 'Checklist',
  SlideType.Timeline: 'Timeline',
  SlideType.Donut: 'Donut',
  SlideType.Images: 'Images',
  SlideType.Table: 'Table',
  SlideType.Bars: 'Bars',
  SlideType.SwotAnalysis: 'SwotAnalysis',
  SlideType.BusinessIdeaPlan: 'BusinessIdeaPlan',
  SlideType.MinimumViableProduct: 'MinimumViableProduct',
  SlideType.Personas: 'Personas',
  SlideType.Funnel: 'Funnel',
  SlideType.Journey: 'Journey',
};

SlideData _$SlideDataFromJson(Map<String, dynamic> json) {
  return SlideData(
    (json['xAxisLabels'] as List)?.map((e) => e as String)?.toList(),
    (json['ySeriesNames'] as List)?.map((e) => e as String)?.toList(),
    (json['ySeries'] as List)
        ?.map((e) => (e as List)?.map((e) => (e as num)?.toDouble())?.toList())
        ?.toList(),
    (json['tableRows'] as List)
        ?.map((e) => e == null
            ? null
            : HeaderAndContent.fromJson(e as Map<String, dynamic>))
        ?.toList(),
  );
}

Map<String, dynamic> _$SlideDataToJson(SlideData instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('xAxisLabels', instance.xAxisLabels);
  writeNotNull('ySeriesNames', instance.ySeriesNames);
  writeNotNull('ySeries', instance.ySeries);
  writeNotNull('tableRows', instance.tableRows);
  return val;
}

HeaderAndContent _$HeaderAndContentFromJson(Map<String, dynamic> json) {
  return HeaderAndContent(
    json['header'] as String,
    json['content'] as String,
    json['marker'] as int,
    json['timestamp'] as int,
  );
}

Map<String, dynamic> _$HeaderAndContentToJson(HeaderAndContent instance) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('header', instance.header);
  writeNotNull('content', instance.content);
  writeNotNull('marker', instance.marker);
  writeNotNull('timestamp', instance.timestamp);
  return val;
}
