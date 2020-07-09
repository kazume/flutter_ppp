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
  Personas,
  Funnel,
  Journey,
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

  String get editHint => null;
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
  SlideData.chart(this.xAxisLabels, this.ySeriesNames, this.ySeries);
  bool get hasChart =>
      (xAxisLabels != null && ySeriesNames != null && ySeries != null);
  void addX(String label) {
    xAxisLabels.add(label);
  }

  void removeX(int index) {
    if (index < xAxisLabels.length) {
      xAxisLabels.removeAt(index);
      for (final y in ySeries) {
        if (index < y.length) y.removeAt(index);
      }
    }
  }

  void addSeries(String name) {
    ySeriesNames.add(name);
    ySeries.add(<double>[]);
  }

  void removeSeries(int index) {
    if (index < ySeriesNames.length) {
      ySeriesNames.removeAt(index);
      ySeries.removeAt(index);
    }
  }

  void setYValue(int seriesIndex, int index, double value) {
    if (seriesIndex < ySeries.length) {
      if (index < ySeries[seriesIndex].length) {
        ySeries[seriesIndex][index] = value;
      } else if (index == ySeries[seriesIndex].length) {
        ySeries[seriesIndex].add(value);
      }
    }
  }

  // fot type table 30/70:
  List<TableRow> tableRows;
  SlideData.table(this.tableRows);
  bool get hasTable => (tableRows != null);

  // add other types here...

  // one full constructor needed for JSON generation
  SlideData(this.xAxisLabels, this.ySeriesNames, this.ySeries, this.tableRows);

  factory SlideData.fromJson(Map<String, dynamic> json) =>
      _$SlideDataFromJson(json);

  Map<String, dynamic> toJson() => _$SlideDataToJson(this);
}
