import 'package:json_annotation/json_annotation.dart' as j;
import 'package:ppp/data/model/slides/business_idea_slide.dart';
import 'package:ppp/data/model/slides/chart_slide.dart';
import 'package:ppp/data/model/slides/checklist_slide.dart';
import 'package:ppp/data/model/slides/donut_slide.dart';
import 'package:ppp/data/model/slides/funnel_slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/data/model/slides/journey_slide.dart';
import 'package:ppp/data/model/slides/minimum_viable_product_slide.dart';
import 'package:ppp/data/model/slides/personas_slide.dart';
import 'package:ppp/data/model/slides/table_slide.dart';
import 'package:ppp/data/model/slides/text_slide.dart';
import 'package:ppp/data/model/slides/timeline_slide.dart';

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

  Slide copy() {
    Slide c;
    switch (type) {
      case SlideType.Text:
        c = TextSlide(id: id, briefingId: briefingId, name: name);
        break;
      case SlideType.BusinessIdeaPlan:
        c = BusinessIdeaSlide(id: id, briefingId: briefingId, name: name);
        break;
      case SlideType.Donut:
        c = DonutSlide(id: id, briefingId: briefingId, name: name);
        break;
      case SlideType.Chart:
        c = ChartSlide(id: id, briefingId: briefingId, name: name);
        break;
      case SlideType.Images:
        c = ImagesSlide(
            id: id,
            briefingId: briefingId,
            name: name,
            documentsDirectory: (this as ImagesSlide).documentsDirectory);
        break;
      case SlideType.Timeline:
        c = TimelineSlide(id: id, briefingId: briefingId, name: name);
        break;
      case SlideType.Table:
        c = TableSlide(id: id, briefingId: briefingId, name: name);
        break;
      case SlideType.Funnel:
        c = FunnelSlide(id: id, briefingId: briefingId, name: name);
        break;
      case SlideType.MinimumViableProduct:
        c = MinimumViableProductSlide(
            id: id, briefingId: briefingId, name: name);
        break;
      case SlideType.Personas:
        c = PersonasSlide(id: id, briefingId: briefingId, name: name);
        break;
      case SlideType.Journey:
        c = JourneySlide(id: id, briefingId: briefingId, name: name);
        break;
      case SlideType.Checklist:
        c = ChecklistSlide(id: id, briefingId: briefingId, name: name);
        break;
      case SlideType.Bars:
      case SlideType.SwotAnalysis:
        c = Slide(id: id, briefingId: briefingId, type: type, name: name);
        break;
    }

    c
      ..content = content
      ..data = data?.copy()
      ..lastEdit = lastEdit
      ..sortPosition = sortPosition;

    return c;
  }

  /// override if file system operations are needed;
  /// should be executed before saving changes to the database
  Future<void> commit() async {}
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

  SlideData copy() {
    var c = SlideData(
      xAxisLabels?.map((e) => e).toList(),
      ySeriesNames?.map((e) => e).toList(),
      ySeries?.map((e) => List<double>.from(e)).toList(),
      tableRows
          ?.map(
            (e) => HeaderAndContent(e.header, e.content, e.marker, e.timestamp),
          )
          .toList(),
    );
    return c;
  }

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
    tableRows!.insert(to, element);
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
