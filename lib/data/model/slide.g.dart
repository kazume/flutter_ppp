// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slide.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Slide _$SlideFromJson(Map<String, dynamic> json) => Slide(
      id: (json['id'] as num).toInt(),
      briefingId: (json['briefingId'] as num).toInt(),
      type: $enumDecode(_$SlideTypeEnumMap, json['type']),
      name: json['name'] as String,
    )
      ..content = json['content'] as String?
      ..data = json['data'] == null
          ? null
          : SlideData.fromJson(json['data'] as Map<String, dynamic>)
      ..lastEdit = json['lastEdit'] == null
          ? null
          : DateTime.parse(json['lastEdit'] as String)
      ..sortPosition = (json['sortPosition'] as num?)?.toInt();

Map<String, dynamic> _$SlideToJson(Slide instance) => <String, dynamic>{
      'id': instance.id,
      'briefingId': instance.briefingId,
      'type': _$SlideTypeEnumMap[instance.type]!,
      'name': instance.name,
      if (instance.content case final value?) 'content': value,
      if (instance.data case final value?) 'data': value,
      if (instance.lastEdit?.toIso8601String() case final value?)
        'lastEdit': value,
      if (instance.sortPosition case final value?) 'sortPosition': value,
    };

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

Map<String, dynamic> _$SlideDataToJson(SlideData instance) => <String, dynamic>{
      if (instance.xAxisLabels case final value?) 'xAxisLabels': value,
      if (instance.ySeriesNames case final value?) 'ySeriesNames': value,
      if (instance.ySeries case final value?) 'ySeries': value,
      if (instance.tableRows case final value?) 'tableRows': value,
    };

HeaderAndContent _$HeaderAndContentFromJson(Map<String, dynamic> json) =>
    HeaderAndContent(
      json['header'] as String,
      json['content'] as String?,
      (json['marker'] as num?)?.toInt() ?? 0,
      (json['timestamp'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$HeaderAndContentToJson(HeaderAndContent instance) =>
    <String, dynamic>{
      'header': instance.header,
      if (instance.content case final value?) 'content': value,
      'marker': instance.marker,
      'timestamp': instance.timestamp,
    };
