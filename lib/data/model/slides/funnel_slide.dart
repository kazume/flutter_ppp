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

  @override
  // TODO: implement editHint
  String get editHint => 'REFACTOR THIS!';

  int get numberOfSteps =>
      (data?.hasChart == true) ? data.xAxisLabels.length : 0;

  List<FunnelValue> get steps => (data?.hasChart == true)
      ? List.generate(numberOfSteps,
          (i) => FunnelValue(data.xAxisLabels[i], data.ySeries[0][i]))
      : [];

  void addStep(String name, double estimate) {
    if (!(data?.hasChart == true)) {
      data = SlideData.emptyFunnel();
    }
    data.addX(name);
    data.setYValue(0, numberOfSteps - 1, estimate);
  }
  void removeStepAt(int index) => data.removeX(index);

  void setEstimateAt(int index, double estimate) =>
      data.setYValue(0, index, estimate);

  void setNameAt(int index, String name) => data.renameX(index, name);
}

class FunnelValue {
  final String name;
  final double estimate;

  FunnelValue(this.name, this.estimate);
}
