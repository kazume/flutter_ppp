import 'package:flutter/material.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/chart_slide.dart';
import 'package:ppp/data/model/slides/donut_slide.dart';
import 'package:ppp/data/model/slides/funnel_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/slides/chart_slide_widget.dart';
import 'package:ppp/ui/slides/donut_slide_widget.dart';
import 'package:ppp/ui/slides/funnel_slide_widget.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ExportSlidesStack extends StatelessWidget {
  final Repository repository;
  final int briefingId;
  final List<GlobalKey?>? keysList;
  final VoidCallback? onDrawFinished;

  const ExportSlidesStack({
    required this.repository,
    required this.briefingId,
    this.keysList,
    this.onDrawFinished,
  });

  @override
  Widget build(BuildContext context) {
    final chartSlides = repository.getAllSlidesForBriefing(briefingId);

    print('exportStack.build()');

    return FutureBuilder<List<Slide>>(
      future: chartSlides,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          keysList!.clear();
          WidgetsBinding.instance!.addPostFrameCallback((timeStamp) {
            onDrawFinished?.call();
          });
          final slides = snapshot.data!;
          return Stack(
            children: slides.map((slide) {
              if (slide.type == SlideType.Chart) {
                //print('add key for chart, length before is ${keysList.length}');
                final key = GlobalKey();
                keysList!.add(key);
                return ChartSlideWidget(
                  slide as ChartSlide,
                  repaintBoundaryKey: key,
                );
              } else if (slide.type == SlideType.Donut) {
                final key = GlobalKey /* <SfCartesianChartState> */ ();
                keysList!.add(key);
                return DonutSlideWidget(
                  slide as DonutSlide,
                  repaintBoundaryKey: key,
                  // exportKey: key,
                );
              } else if (slide.type == SlideType.Funnel) {
                final key = GlobalKey();
                keysList!.add(key);
                return FunnelSlideWidget(
                  slide as FunnelSlide,
                  repaintBoundaryKey: key,
                );
              } else {
                keysList!.add(null);
                return Text(slide.name);
              }
            }).toList(),
          );
        }
        return Text('please wait...');
      },
    );
  }
}
