import 'package:flutter/material.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/donut_slide.dart';
import 'package:ppp/ui/widgets/slides/slide_widget_factory.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class DonutSlideWidgetBuilder implements SlideWidgetBuilder {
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
    return Container();
  }

  @override
  Widget buildWidget(Slide slide) => DonutSlideWidget(slide as DonutSlide);
}

class DonutSlideWidget extends StatelessWidget {
  final DonutSlide slide;
  DonutSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        AspectRatio(
          aspectRatio: 1.5,
          child: SfCircularChart(
            series: slide.series,
            tooltipBehavior: TooltipBehavior(
              enable: true,
              //format: 'point.y series.name',
            ),
            legend: Legend(
              isVisible: true,
              itemPadding: 7.0,
              position: LegendPosition.right,
              overflowMode: LegendItemOverflowMode.wrap,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: SingleChildScrollView(
            child: Text(slide.content ?? ''),
          ),
        ),
      ],
    );
  }
}
