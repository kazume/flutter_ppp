import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart' as j;

part 'slide.g.dart';

@j.JsonSerializable()
class HeaderAndContent {
  String header;
  String content;
  int marker;

  HeaderAndContent(this.header, this.content, [this.marker = 0]);

  factory HeaderAndContent.fromJson(Map<String, dynamic> json) =>
      _$HeaderAndContentFromJson(json);

  Map<String, dynamic> toJson() => _$HeaderAndContentToJson(this);
}

@j.JsonSerializable()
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

  factory Slide.fromJson(Map<String, dynamic> json) => _$SlideFromJson(json);

  String get editHint => null;

  Map<String, dynamic> toJson() => _$SlideToJson(this);
}

// Slide content

@j.JsonSerializable()
class SlideData {
  List<String>
      xAxisLabels; // TODO: rework accessors to set to null if empty and create lists on the fly

  // for type chart:
  List<String> ySeriesNames;
  List<List<double>> ySeries;
  List<HeaderAndContent> tableRows;

  SlideData(this.xAxisLabels, this.ySeriesNames, this.ySeries, this.tableRows);

  SlideData.chart(this.xAxisLabels, this.ySeriesNames, this.ySeries);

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

  factory SlideData.fromJson(Map<String, dynamic> json) =>
      _$SlideDataFromJson(json);

  SlideData.table(this.tableRows);

  bool get hasChart =>
      (xAxisLabels != null && ySeriesNames != null && ySeries != null);

  bool get hasTable => (tableRows != null);

  void addRow(String header, String content, [int marker]) {
    if (!hasTable) {
      tableRows = [];
    }
    tableRows.add(HeaderAndContent(header, content, marker));
  }

  // for type table :
  void addSeries(String name) {
    ySeriesNames.add(name);
    ySeries.add(List.generate(xAxisLabels.length, (_) => 0.0));
  }

  void addX(String label) {
    if (xAxisLabels == null) {
      xAxisLabels = [label];
    } else {
      xAxisLabels.add(label);
    }
    if (ySeries == null) {
      ySeries = [
        [0.0]
      ];
    } else {
      for (final y in ySeries) {
        y.add(0.0);
      }
    }
  }

  void deleteRow(int index) {
    tableRows.removeAt(index);
    if (tableRows.isEmpty) tableRows = null;
  }

  void moveRow({@required int from, @required int to}) {
    final element = tableRows.removeAt(from);
    if (to > from) {
      tableRows.insert(to - 1, element);
    } else {
      tableRows.insert(to, element);
    }
  }

  void removeSeries(int index) {
    if (index < ySeriesNames.length) {
      ySeriesNames.removeAt(index);
      ySeries.removeAt(index);
    }
  }

  void removeX(int index) {
    if (index < xAxisLabels.length) {
      xAxisLabels.removeAt(index);
      for (final y in ySeries) {
        if (index < y.length) y.removeAt(index);
      }
    }
  }

  void renameSeries(int index, String name) {
    ySeriesNames[index] = name;
  }

  // for type images:
  // re-useing HeaderAndContent
  // header .... the descriptive text
  // content ... the file path of the image

  // add other types here...

  // one full constructor needed for JSON generation
  void renameX(int index, String label) {
    xAxisLabels[index] = label;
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

  Map<String, dynamic> toJson() => _$SlideDataToJson(this);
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
