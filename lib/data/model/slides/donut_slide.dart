import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class DonutSlide extends Slide {
  DonutSlide(
      {@required int id, @required int briefingId, @required String name})
      : super(
            id: id, briefingId: briefingId, type: SlideType.Donut, name: name);

  @override
  String get editHint => 'tap & type, swipe to delete';

  int get numberOfSlices =>
      (data?.hasChart == true) ? data.xAxisLabels.length : 0;

  List<DoughnutSeries<DonutSlice, String>> get series => [
        DoughnutSeries<DonutSlice, String>(
          dataSource: slices,
          xValueMapper: (data, _) => (data.name.length > 11)
              ? '${data.name.substring(0, 10)}…'
              : data.name,
          yValueMapper: (data, _) => data.value,
          pointColorMapper: (data, index) =>
              (index < ColorPalette.chartColors.length)
                  ? ColorPalette.chartColors[index]
                  : ColorPalette.accentColor,
        )
      ];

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
//      [
//        DonutSlice('Coal', 56.2),
//        DonutSlice('Large Hydro', 12.7),
//        DonutSlice('Small Hydro', 1.3),
//        DonutSlice('Solar Power', 8),
//        DonutSlice('Winds', 11.1),
//      ];

//  @override
//  String get content =>
//      'A significant growth through innovative projects, particularly through the launch of ASiS Ria3, the new HTML5 business platform, with an investment of approximately EUR 130,000.';
}

class DonutSlice {
  final String name;
  final double value;

  DonutSlice(this.name, this.value);
}
