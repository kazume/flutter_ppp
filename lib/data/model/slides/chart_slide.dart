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
  int get numberOfXLabels =>
      data?.hasChart == true ? data.xAxisLabels.length : 0;

  List<String> get seriesLabels =>
      (numberOfSeries > 0) ? data.ySeriesNames : [];

  List<String> get xLabels => (numberOfXLabels > 0) ? data.xAxisLabels : [];

  List<SimpleChartValues> get chartValues => List.generate(
      numberOfXLabels,
      (i) => SimpleChartValues(
            xLabels[i],
            valueAt(x: i, series: 0),
            valueAt(x: i, series: 1),
          ));

  double valueAt({@required int x, @required int series}) {
    if (x < numberOfXLabels) {
      if (series < numberOfSeries) {
        return data.ySeries[series][x];
      }
    }
    return double.nan;
  }

  void addX(String xLabel) => data.addX(xLabel);
  void removeXAt(int index) => data.removeX(index);
  void renameXAt(int index, String label) => data.renameX(index, label);
  void addSeries(String name) => data.addSeries(name);
  void removeSeriesAt(int index) => data.removeSeries(index);
  void renameSeriesAt(int index, String name) => data.renameSeries(index, name);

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

class SimpleChartValues {
  final String xLabel;
  final double y1;
  final double y2;

  SimpleChartValues(this.xLabel, this.y1, this.y2);
}
