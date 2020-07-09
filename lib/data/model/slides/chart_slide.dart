import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';

class ChartSlide extends Slide {
  ChartSlide(
      {@required int id, @required int briefingId, @required String name})
      : super(
            id: id, briefingId: briefingId, type: SlideType.Chart, name: name);

  @override
  String get editHint => 'tap & type, swipe to delete';

  int get numberOfLines => data.hasChart ? data.ySeries.length : 0;

  String get description => content;
  set description(String d) => content = d;

  void addX(String xLabel) => data.addX(xLabel);
  void removeXAt(int index) => data.removeX(index);
  void addLine(String name) => data.addSeries(name);
  void removeLineAt(int index) => data.removeSeries(index);

  void setValue(
          {@required int seriesIndex,
          @required int xIndex,
          @required double value}) =>
      data.setYValue(seriesIndex, xIndex, value);
}
