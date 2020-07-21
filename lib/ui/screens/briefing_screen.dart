import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/screens/add_slide_screen.dart';
import 'package:ppp/ui/screens/edit_slide_screen.dart';
import 'package:ppp/ui/screens/manage_slides_screen.dart';
import 'package:ppp/ui/widgets/bottom_bar_frame.dart';
import 'package:ppp/ui/widgets/fading_route.dart';
import 'package:ppp/ui/widgets/ppp_app_bars.dart';
import 'package:ppp/ui/widgets/slide_screen_header.dart';
import 'package:ppp/ui/widgets/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';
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
  BriefingScreenBloc briefingBloc;

  @override
  void initState() {
    super.initState();
    pageController.addListener(
      () => briefingBloc.setCurrentPageIndex(pageController.page),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    repository = Provider.of<Repository>(context);
    briefingBloc = BriefingScreenBloc(
      repository: repository,
      briefingId: widget.briefingId,
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    briefingBloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BottomBarFrame.colored(
      appBar: PppAppBar(
        actions: <Widget>[
          IconButton(
            icon: Icon(PppIcons.ui_settings),
            onPressed: () {},
          )
        ],
      ),
      content: _buildContent(),
      bottomAppBar: PppBottomAppBar.colored(
        leftBottomBarIconButton: IconButton(
          icon: Icon(PppIcons.ui_manage_slides),
          onPressed: () {
            Navigator.of(context).push(
              FadingRoute(
                widget: ManageSlidesScreen(briefingId: widget.briefingId),
              ),
            );
          },
        ),
        rightBottomBarIconButton: IconButton(
          icon: Icon(PppIcons.ui_add),
          onPressed: () {
            Navigator.of(context).push(
              FadingRoute(
                widget: AddSlideScreen(briefingId: widget.briefingId),
              ),
            );
          },
        ),
      ),
      fabBackgroundColor: ColorPalette.secondaryFloatingActionBarColor,
      fabIcon: Icon(Icons.edit),
      fabAction: () async {
        final currentIndex = briefingBloc.currentPageIndex?.value;
        if (currentIndex == null) return;
        final slide = briefingBloc.slides?.value[currentIndex];
        if (slide == null) return;
        await repository.startEditOfSlide(slide);
        Navigator.of(context).push(
          FadingRoute(
            widget: EditSlideScreen(slide: slide),
          ),
        );
      },
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        StreamBuilder<Briefing>(
            stream: briefingBloc.briefing,
            builder: (context, briefingSnapshot) {
              return StreamBuilder<int>(
                stream: briefingBloc.currentPageIndex,
                builder: (context, pageIndexSnapshot) {
                  final slideNumber = (pageIndexSnapshot.data ?? 0) + 1;
                  final numberOfSlides =
                      briefingSnapshot.data?.numberOfSlides ?? 1;
                  final slidesWord = numberOfSlides == 1 ? 'SLIDE' : 'SLIDES';
                  return SlideScreenHeader(
                    briefingName:
                        briefingSnapshot.data?.name?.toUpperCase() ?? '',
                    subtitle: '$slideNumber/$numberOfSlides $slidesWord',
                  );
                },
              );
            }),
        Expanded(
          child: StreamBuilder<List<Slide>>(
            stream: briefingBloc.slides,
            builder: (context, snapshot) {
              if (!snapshot.hasData) return Container();
              return PageView(
                controller: pageController,
                children: snapshot.data.map((slide) =>
                    /*Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(slide.name),
                            SizedBox(height: 12),
                            if (slide.type == SlideType.Text) Text(slide.content),
                            if (slide.type == SlideType.Chart)
                              _createSomeChartFrom(slide),
                          ],
                        ),
                      ),
                    )*/
                    SlideWidgetFactory.getWidgetFor(slide: slide)).toList(),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _createSomeChartFrom(Slide slide) {
    print('slide.data.xLabels = ${slide.data.xAxisLabels}');
    return Container(
      child: Column(
        children: <Widget>[
          text(slide.briefingId),
          text(slide.type),
          text(slide.data),
          text(slide.data.tableRows),
          _chartFrom(slide),
          Wrap(
            spacing: 12.0,
            children: <Widget>[
              OutlineButton(
                  child: Text('try something'),
                  onPressed: () {
                    slide.data.addSeries('TEST');
                    final labels = ['JAN', 'FEB', 'MAR', 'APR', 'MAY'];
                    labels.forEach((e) => slide.data.addX(e));
                    final values = <double>[35800, 36300, 21240, 3960, 5400];
                    List.generate(
                        values.length,
                        (i) => slide.data.setYValue(
                            slide.data.ySeriesNames.length - 1, i, values[i]));

                    repository.updateSlideDataOf(slide);
                  }),
              OutlineButton(
                  child: Text('remove Series'),
                  onPressed: () {
                    slide.data.removeSeries(0);
                    repository.updateSlideDataOf(slide);
                  }),
              OutlineButton(
                  child: Text('add X'),
                  onPressed: () async {
                    slide.data.addX('JUN');
                    await repository.updateSlideDataOf(slide);
                  }),
              OutlineButton(
                  child: Text('remove last X'),
                  onPressed: () async {
                    slide.data.removeX(slide.data.xAxisLabels.length - 1);
                    await repository.updateSlideDataOf(slide);
                  }),
              OutlineButton(
                  child: Text('add 1 val at end'),
                  onPressed: () async {
                    if ((slide?.data?.ySeries?.length ?? 0) > 0) {
                      final lastPos = slide.data.ySeries[0].length;
                      slide.data.setYValue(0, lastPos, 12345.0);
                      await repository.updateSlideDataOf(slide);
                    }
                  }),
            ],
          ),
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

class BriefingScreenBloc {
  final Repository repository;
  final _briefing = BehaviorSubject<Briefing>();
  final _slides = BehaviorSubject.seeded(List<Slide>());
  final _currentPageIndex = BehaviorSubject.seeded(0);
  StreamSubscription _briefingWatcher;
  StreamSubscription _slidesWatcher;

  BriefingScreenBloc({@required this.repository, @required int briefingId}) {
    _briefingWatcher = repository
        .watchBriefing(briefingId)
        .listen((briefing) => _briefing.add(briefing));
    _slidesWatcher = repository
        .watchAllSlidesForBriefing(briefingId)
        .listen((slides) => _slides.add(slides));
  }

  ValueStream<Briefing> get briefing => _briefing.stream;

  ValueStream<List<Slide>> get slides => _slides.stream;

  ValueStream<int> get currentPageIndex => _currentPageIndex.stream;

  void setCurrentPageIndex(double index) => _currentPageIndex.add(index.round());

  void dispose() {
    _briefingWatcher.cancel();
    _slidesWatcher.cancel();
    _briefing.close();
    _slides.close();
    _currentPageIndex.close();
  }
}