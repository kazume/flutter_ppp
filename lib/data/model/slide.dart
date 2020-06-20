import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart' as j;

part 'slide.g.dart';

enum SlideType {
  Text,
  Chart,
  Checklist,
  Timeline,
  Donut,
  Images,
  Table,
  Bars,
  SwotAnalysis,
  BusinessIdeaPlan,
  MinimumViableProduct,
}

class Slide {
  int id;
  int briefingId;
  SlideType type;

  String name;
  String content;
  SlideData data;
  DateTime lastEdit;
  int sortPosition;

  Slide(
      {@required this.id,
      @required this.briefingId,
      @required this.type,
      @required this.name});
}

// Slide content

@j.JsonSerializable()
class TableRow {
  String header;
  String content;

  TableRow(this.header, this.content);

  factory TableRow.fromJson(Map<String, dynamic> json) =>
      _$TableRowFromJson(json);

  Map<String, dynamic> toJson() => _$TableRowToJson(this);
}

@j.JsonSerializable()
class SlideData {
  // for type chart:
  List<String> xAxisLabels;
  List<String> ySeriesNames;
  List<List<double>> ySeries;

  // fot type table 30/70:
  List<TableRow> tableRows;

  // add other types here...
  SlideData(this.xAxisLabels, this.ySeriesNames, this.ySeries, this.tableRows);
  SlideData.chart(this.xAxisLabels, this.ySeriesNames, this.ySeries);
  SlideData.table(this.tableRows);

  factory SlideData.fromJson(Map<String, dynamic> json) =>
      _$SlideDataFromJson(json);

  Map<String, dynamic> toJson() => _$SlideDataToJson(this);
}
