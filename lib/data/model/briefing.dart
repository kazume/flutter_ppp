import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart' as j;

part 'briefing.g.dart';

@j.JsonSerializable()
class Briefing {
  int id;
  String name;
  int? sortPosition;

  int numberOfSlides = 0;
  bool starred;
  DateTime? lastEdit;
  DateTime? createdAt;

  Briefing({required this.id, required this.name, this.starred = false});

  factory Briefing.fromJson(Map<String, dynamic> json) =>
      _$BriefingFromJson(json);
  Map<String, dynamic> toJson() => _$BriefingToJson(this);
}
