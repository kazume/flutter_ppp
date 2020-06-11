// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'slide.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TableRow _$TableRowFromJson(Map<String, dynamic> json) {
  return TableRow(
    json['header'] as String,
    json['content'] as String,
  );
}

Map<String, dynamic> _$TableRowToJson(TableRow instance) => <String, dynamic>{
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
  )..tableRows = (json['tableRows'] as List)
      ?.map((e) =>
          e == null ? null : TableRow.fromJson(e as Map<String, dynamic>))
      ?.toList();
}

Map<String, dynamic> _$SlideDataToJson(SlideData instance) => <String, dynamic>{
      'xAxisLabels': instance.xAxisLabels,
      'ySeriesNames': instance.ySeriesNames,
      'ySeries': instance.ySeries,
      'tableRows': instance.tableRows,
    };
