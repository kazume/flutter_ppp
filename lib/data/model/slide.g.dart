// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slide.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HeaderAndContent _$HeaderAndContentFromJson(Map<String, dynamic> json) {
  return HeaderAndContent(
    json['header'] as String,
    json['content'] as String,
  );
}

Map<String, dynamic> _$HeaderAndContentToJson(HeaderAndContent instance) =>
    <String, dynamic>{
      'header': instance.header,
      'content': instance.content,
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

Map<String, dynamic> _$SlideDataToJson(SlideData instance) => <String, dynamic>{
      'xAxisLabels': instance.xAxisLabels,
      'ySeriesNames': instance.ySeriesNames,
      'ySeries': instance.ySeries,
      'tableRows': instance.tableRows,
    };
