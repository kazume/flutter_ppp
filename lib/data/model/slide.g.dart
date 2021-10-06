// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slide.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Slide _$SlideFromJson(Map<String, dynamic> json) => Slide(
      id: json['id'] as int,
      briefingId: json['briefingId'] as int,
      type: _$enumDecode(_$SlideTypeEnumMap, json['type']),
      name: json['name'] as String,
    )
      ..content = json['content'] as String?
      ..data = json['data'] == null
          ? null
          : SlideData.fromJson(json['data'] as Map<String, dynamic>)
      ..lastEdit = json['lastEdit'] == null
          ? null
          : DateTime.parse(json['lastEdit'] as String)
      ..sortPosition = json['sortPosition'] as int?;

Map<String, dynamic> _$SlideToJson(Slide instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'briefingId': instance.briefingId,
    'type': _$SlideTypeEnumMap[instance.type],
    'name': instance.name,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('content', instance.content);
  writeNotNull('data', instance.data);
  writeNotNull('lastEdit', instance.lastEdit?.toIso8601String());
  writeNotNull('sortPosition', instance.sortPosition);
  return val;
}

K _$enumDecode<K, V>(
  Map<K, V> enumValues,
  Object? source, {
  K? unknownValue,
}) {
  if (source == null) {
    throw ArgumentError(
      'A value must be provided. Supported values: '
      '${enumValues.values.join(', ')}',
    );
  }

  return enumValues.entries.singleWhere(
    (e) => e.value == source,
    orElse: () {
      if (unknownValue == null) {
        throw ArgumentError(
          '`$source` is not one of the supported values: '
          '${enumValues.values.join(', ')}',
        );
      }
      return MapEntry(unknownValue, enumValues.values.first);
    },
  ).key;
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

SlideData _$SlideDataFromJson(Map<String, dynamic> json) => SlideData(
      (json['xAxisLabels'] as List<dynamic>?)?.map((e) => e as String).toList(),
      (json['ySeriesNames'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      (json['ySeries'] as List<dynamic>?)
          ?.map((e) =>
              (e as List<dynamic>).map((e) => (e as num).toDouble()).toList())
          .toList(),
      (json['tableRows'] as List<dynamic>?)
          ?.map((e) => HeaderAndContent.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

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

HeaderAndContent _$HeaderAndContentFromJson(Map<String, dynamic> json) =>
    HeaderAndContent(
      json['header'] as String,
      json['content'] as String?,
      json['marker'] as int? ?? 0,
      json['timestamp'] as int? ?? 0,
    );

Map<String, dynamic> _$HeaderAndContentToJson(HeaderAndContent instance) {
  final val = <String, dynamic>{
    'header': instance.header,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('content', instance.content);
  val['marker'] = instance.marker;
  val['timestamp'] = instance.timestamp;
  return val;
}
