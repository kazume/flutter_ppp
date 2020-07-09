import 'package:flutter/material.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/ui/widgets/slides/slide_widget_factory.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    // TODO: implement buildEditWidget
    throw UnimplementedError();
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    throw UnimplementedError();
  }

  @override
  Widget buildSummaryWidget(BuildContext context) {
    // TODO: implement buildSummaryWidget
    throw UnimplementedError();
  }

  @override
  Widget buildWidget(Slide slide) {
    return ChartSlideWidget(slide);
  }
}

class ChartSlideWidget extends StatelessWidget {
  final Slide slide;

  ChartSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return SfCartesianChart(
      primaryXAxis: CategoryAxis(),
      series: slide.data,
      tooltipBehavior: TooltipBehavior(enable: true),
    );
  }
}

