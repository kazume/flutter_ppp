import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/ui/common/labeled_values.dart';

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

  // TODO: check if we want to keep using the ChartValueHolder or the general
  //  LabeledNumbers class
  List<LabeledNumbers> get chartValues => List.generate(
        numberOfXLabels,
        (i) {
          final yValues = List.generate(
            numberOfSeries,
            (j) => valueAt(x: i, series: j),
          );
          return LabeledNumbers(label: xLabels[i], numbers: yValues);
        },
      );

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

  List<ChartSeriesSourceData> get seriesSource => List.generate(
      numberOfSeries,
      (i) => ChartSeriesSourceData(
          data.ySeriesNames[i], data.ySeries[i], data.xAxisLabels));
}

//class ChartValuesHolder {
//  final String x;
//  final List<num> y;
//
//  ChartValuesHolder(this.x, this.y);
//}

class ChartSeriesSourceData {
  final String name;
  final List<double> dataSource;
  final List<String> x;

  ChartSeriesSourceData(this.name, this.dataSource, this.x);

  String xValueMapper(double value, int position) => x[position];

  num yValueMapper(double value, int position) => value;
}
