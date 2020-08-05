import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';

class DonutSlide extends Slide {
  DonutSlide(
      {@required int id, @required int briefingId, @required String name})
      : super(
            id: id, briefingId: briefingId, type: SlideType.Donut, name: name);

  @override
  String get editHint => 'tap & type, swipe to delete';

  int get numberOfSlices =>
      (data?.hasChart == true) ? data.xAxisLabels.length : 0;

  void addSlice({@required String name, @required double value}) {
    data.addX(name);
    data.setYValue(0, numberOfSlices - 1, value);
  }

  void renameSliceAt({@required int index, @required String to}) {
    data.renameX(index, to);
  }

  void changeValueAt({@required int index, @required double to}) {
    data.setYValue(0, index, to);
  }

  void deleteSliceAt({@required int index}) {
    data.removeX(index);
  }

  List<DonutSlice> get slices => (data?.hasChart == true)
      ? List.generate(
          numberOfSlices,
          (index) =>
              DonutSlice(data.xAxisLabels[index], data.ySeries[0][index]))
      : [];
}

class DonutSlice {
  final String name;
  final double value;

  DonutSlice(this.name, this.value);
}
