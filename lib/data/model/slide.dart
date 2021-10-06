import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart' as j;

part 'slide.g.dart';

@j.JsonSerializable()
class Slide {
  int id;
  int briefingId;
  SlideType type;

  String name;
  String? content;
  SlideData? data;
  DateTime? lastEdit;
  int? sortPosition;

  Slide({
    required this.id,
    required this.briefingId,
    required this.type,
    required this.name,
  });

  factory Slide.fromJson(Map<String, dynamic> json) => _$SlideFromJson(json);
  Map<String, dynamic> toJson() => _$SlideToJson(this);
}

enum SlideType {
  // and their status with respect to data model / database
  Text, // done
  Chart, // done
  Checklist, // done
  Timeline, // done
  Donut, // done
  Images, // done
  Table, // done
  Bars, // ??? not in the XD
  SwotAnalysis, // done
  BusinessIdeaPlan, // needs more info from OO, but trivial
  MinimumViableProduct, // done
  Personas, // done
  Funnel, // done
  Journey, // needs more info from OO, but trivial
}

@j.JsonSerializable()
class SlideData {
  // TODO: rework accessors to set to null if empty and create lists on the fly?

  List<String>? xAxisLabels;
  List<String>? ySeriesNames;
  List<List<double>>? ySeries;

  List<HeaderAndContent>? tableRows;

  SlideData(this.xAxisLabels, this.ySeriesNames, this.ySeries, this.tableRows);

  SlideData.empty();

  SlideData.emptyChart()
      : xAxisLabels = [],
        ySeriesNames = [],
        ySeries = [];

  SlideData.emptyFunnel()
      : xAxisLabels = [],
        ySeriesNames = [],
        ySeries = [[]];

  SlideData.emptyDonut() : this.emptyFunnel();

  SlideData.emptyTable() : tableRows = [];

  SlideData.table(this.tableRows);

  bool get hasChart =>
      (xAxisLabels != null && ySeriesNames != null && ySeries != null);

  bool get hasTable => (tableRows != null);

  void addTableRow(String header, String? content, [int marker = 0]) {
    if (!hasTable) {
      tableRows = [];
    }
    tableRows!.add(HeaderAndContent(header, content, marker));
  }

  void moveTableRow({required int from, required int to}) {
    final element = tableRows!.removeAt(from);
    if (to > from) {
      tableRows!.insert(to - 1, element);
    } else {
      tableRows!.insert(to, element);
    }
  }

  void deleteTableRow(int index) {
    tableRows!.removeAt(index);
    if (tableRows!.isEmpty) tableRows = null;
  }

  void addSeries(String name) {
    ySeriesNames!.add(name);
    ySeries!.add(List.generate(xAxisLabels!.length, (_) => 0.0));
  }

  void renameSeries(int index, String name) {
    ySeriesNames![index] = name;
  }

  void removeSeries(int index) {
    if (index < ySeriesNames!.length) {
      ySeriesNames!.removeAt(index);
      ySeries!.removeAt(index);
    }
  }

  void addX(String label) {
    if (xAxisLabels == null) {
      xAxisLabels = [label];
    } else {
      xAxisLabels!.add(label);
    }
    if (ySeries == null) {
      ySeries = [
        [0.0]
      ];
    } else {
      for (final y in ySeries!) {
        y.add(0.0);
      }
    }
  }

  void renameX(int index, String label) {
    if (index < xAxisLabels!.length) xAxisLabels![index] = label;
  }

  void removeX(int index) {
    if (index < xAxisLabels!.length) {
      xAxisLabels!.removeAt(index);
      for (final y in ySeries!) {
        if (index < y.length) y.removeAt(index);
      }
    }
  }

  void setYValue(int seriesIndex, int index, double value) {
    if (seriesIndex < ySeries!.length && index < ySeries![seriesIndex].length) {
      ySeries![seriesIndex][index] = value;
    }
  }

  factory SlideData.fromJson(Map<String, dynamic> json) =>
      _$SlideDataFromJson(json);
  Map<String, dynamic> toJson() => _$SlideDataToJson(this);
}

@j.JsonSerializable()
class HeaderAndContent {
  String header;
  String? content;
  int marker;
  int timestamp;

  HeaderAndContent(
    this.header,
    this.content, [
    this.marker = 0,
    this.timestamp = 0,
  ]) {
    if (timestamp == 0) {
      timestamp = DateTime.now().millisecondsSinceEpoch;
    }
  }

  factory HeaderAndContent.fromJson(Map<String, dynamic> json) =>
      _$HeaderAndContentFromJson(json);
  Map<String, dynamic> toJson() => _$HeaderAndContentToJson(this);
}
