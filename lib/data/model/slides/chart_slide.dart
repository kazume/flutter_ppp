import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartSlide extends Slide {
  ChartSlide(
      {@required int id, @required int briefingId, @required String name})
      : super(
            id: id, briefingId: briefingId, type: SlideType.Chart, name: name);

  @override
  String get editHint => 'tap & type, swipe to delete';

  int get numberOfSeries => data?.hasChart == true ? data.ySeries.length : 0;
  int get numberOfXValues =>
      data?.hasChart == true ? data.xAxisLabels.length : 0;

  void addX(String xLabel) => data.addX(xLabel);
  void removeXAt(int index) => data.removeX(index);
  void renameXAt(int index, String label) => data.renameX(index, label);
  void addSeries(String name) => data.addSeries(name);
  void removeSeriesAt(int index) => data.removeSeries(index);

  void setValue(
          {@required int seriesIndex,
          @required int xIndex,
          @required double value}) =>
      data.setYValue(seriesIndex, xIndex, value);

  List<ChartSeries> get series {
    return List<int>.generate(numberOfSeries, (i) => i)
        .map((i) => SplineSeries(
              name: data.ySeriesNames[i],
              dataSource: data.ySeries[i],
              xValueMapper: (_, pos) => data.xAxisLabels[pos],
              yValueMapper: (val, _) => val,
            ))
        .toList();
  }
}
