import 'package:flutter/material.dart';
import 'package:ppp/data/model/slide.dart' show Slide;
import 'package:ppp/data/model/slides/chart_slide.dart';
import 'package:ppp/ui/widgets/slides/slide_widget_factory.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    return ChartSlideEditWidget();
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    throw UnimplementedError();
  }

  @override
  Widget buildSummaryWidget(BuildContext context) {
    return SummaryWidget(
      title: 'Chart',
      iconData: Icons.insert_chart,
    );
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
    if (slide is ChartSlide) {
      final s = slide as ChartSlide;
      return Column(
        children: <Widget>[
          AspectRatio(
            aspectRatio: 1.5,
            child: SfCartesianChart(
              primaryXAxis: CategoryAxis(),
              series: s.series,
              tooltipBehavior: TooltipBehavior(enable: true),
            ),
          ),
          SingleChildScrollView(
            child: Text(s.description),
          ),
        ],
      );
    }
    return Center(
      child: Text('Slide not of type ChartSlide'),
    );
  }
}

class ChartSlideEditWidget extends StatefulWidget {
  @override
  _ChartSlideEditWidgetState createState() => _ChartSlideEditWidgetState();
}

class _ChartSlideEditWidgetState extends State<ChartSlideEditWidget> {
  @override
  Widget build(BuildContext context) {
    return Table(
      //border: TableBorder.symmetric(inside: BorderSide()),
      defaultVerticalAlignment: TableCellVerticalAlignment.middle,
      children: [
        TableRow(
          children: [
            TableCell(
              child: Center(child: Text('X axis')),
            ),
            TableCell(
              child: Center(
                child: TextField(
                  decoration: null,
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            TableCell(
              child: Center(child: TextField()),
            ),
          ],
        ),
        TableRow(
          children: [
            Text('X axis'),
            TextField(),
            TextField(),
          ],
        ),
        TableRow(
          children: [
            Text('X axis'),
            TextField(),
            TextField(),
          ],
        ),
      ],
    );
  }
}
