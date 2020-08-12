import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';

class FunnelSlide extends Slide {
  FunnelSlide(
      {@required int id, @required int briefingId, @required String name})
      : super(
          id: id,
          briefingId: briefingId,
          type: SlideType.Funnel,
          name: name,
        );

  int get numberOfSteps =>
      (data?.hasChart == true) ? data.xAxisLabels.length : 0;

  void addStep(String name, double estimate) {
    if (!(data?.hasChart == true)) {
      data = SlideData.emptyChart();
    }
    data.addX(name);
    data.setYValue(0, numberOfSteps - 1, estimate);
  }

  void removeStepAt(int index) => data.removeX(index);
  void setNameAt(int index, String name) => data.renameX(index, name);
  void setEstimateAt(int index, double estimate) =>
      data.setYValue(0, index, estimate);

  List<FunnelValueHolder> get steps => (data?.hasChart == true)
      ? List.generate(numberOfSteps,
          (i) => FunnelValueHolder(data.xAxisLabels[i], data.ySeries[0][i]))
      : [];

  @override
  // TODO: implement editHint
  String get editHint => 'REFACTOR THIS!';
}

class FunnelValueHolder {
  final String name;
  final double estimate;

  FunnelValueHolder(this.name, this.estimate);
}
