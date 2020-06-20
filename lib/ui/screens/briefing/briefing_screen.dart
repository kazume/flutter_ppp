import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/screens/briefing/briefing_bloc.dart';
import 'package:ppp/ui/widgets/colored_safe_area.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class BriefingScreen extends StatefulWidget {
  final int briefingId;

  BriefingScreen({Key key, this.briefingId}) : super(key: key);

  @override
  _BriefingScreenState createState() => _BriefingScreenState();
}

class _BriefingScreenState extends State<BriefingScreen> {
  final pageController = PageController();
  Repository repository;
  BriefingBloc briefingBloc;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    repository = Provider.of<Repository>(context);
    briefingBloc = BriefingBloc(
      repository: repository,
      briefingId: widget.briefingId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredSafeArea(
      topColor: ColorPalette.primaryColor,
      child: Scaffold(
        body: StreamBuilder<List<Slide>>(
            stream: briefingBloc.slides,
            builder: (context, snapshot) {
              if (!snapshot.hasData) return Container();
              return PageView(
                controller: pageController,
                children: snapshot.data
                    .map(
                      (slide) => Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(slide.name),
                            SizedBox(height: 12),
                            if (slide.type == SlideType.Text)
                              Text(slide.content),
                            if (slide.type == SlideType.Chart)
                              _createSomeChartFrom(slide),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              );
            }),
      ),
    );
  }

  Widget _createSomeChartFrom(Slide slide) {
    return Container(
      child: Column(
        children: <Widget>[
          text(slide.briefingId),
          text(slide.type),
          text(slide.data),
          _chartFrom(slide),
        ],
      ),
    );
  }

  Widget _chartFrom(Slide slide) {
    return Container(
      child: SfCartesianChart(
        primaryXAxis: CategoryAxis(),
        series: _seriesFromSlide(slide),
        tooltipBehavior: TooltipBehavior(enable: true),
      ),
    );
  }

  List<ChartSeries> _seriesFromSlide(Slide slide) {
    final numLines = slide.data.ySeries.length;
    return List<int>.generate(numLines, (i) => i)
        .map((i) => SplineSeries(
              name: slide.data.ySeriesNames[i],
              dataSource: slide.data.ySeries[i],
              xValueMapper: (_, pos) => slide.data.xAxisLabels[pos],
              yValueMapper: (val, _) => val,
            ))
        .toList();
  }

  Widget text(dynamic d) => Text('$d');
}
