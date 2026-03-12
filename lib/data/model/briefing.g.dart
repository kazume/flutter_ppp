// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'briefing.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Briefing _$BriefingFromJson(Map<String, dynamic> json) => Briefing(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      starred: json['starred'] as bool? ?? false,
    )
      ..sortPosition = (json['sortPosition'] as num?)?.toInt()
      ..numberOfSlides = (json['numberOfSlides'] as num).toInt()
      ..lastEdit = json['lastEdit'] == null
          ? null
          : DateTime.parse(json['lastEdit'] as String)
      ..createdAt = json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String);

Map<String, dynamic> _$BriefingToJson(Briefing instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      if (instance.sortPosition case final value?) 'sortPosition': value,
      'numberOfSlides': instance.numberOfSlides,
      'starred': instance.starred,
      if (instance.lastEdit?.toIso8601String() case final value?)
        'lastEdit': value,
      if (instance.createdAt?.toIso8601String() case final value?)
        'createdAt': value,
    };
