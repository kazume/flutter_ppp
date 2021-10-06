// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'briefing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Briefing _$BriefingFromJson(Map<String, dynamic> json) => Briefing(
      id: json['id'] as int,
      name: json['name'] as String,
      starred: json['starred'] as bool? ?? false,
    )
      ..sortPosition = json['sortPosition'] as int?
      ..numberOfSlides = json['numberOfSlides'] as int
      ..lastEdit = json['lastEdit'] == null
          ? null
          : DateTime.parse(json['lastEdit'] as String)
      ..createdAt = json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String);

Map<String, dynamic> _$BriefingToJson(Briefing instance) {
  final val = <String, dynamic>{
    'id': instance.id,
    'name': instance.name,
  };

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('sortPosition', instance.sortPosition);
  val['numberOfSlides'] = instance.numberOfSlides;
  val['starred'] = instance.starred;
  writeNotNull('lastEdit', instance.lastEdit?.toIso8601String());
  writeNotNull('createdAt', instance.createdAt?.toIso8601String());
  return val;
}
