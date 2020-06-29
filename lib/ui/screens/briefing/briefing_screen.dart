import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/screens/briefing/briefing_screen_bloc.dart';
import 'package:ppp/ui/screens/edit_slide/edit_slide_screen.dart';
import 'package:ppp/ui/widgets/bottom_bar_frame.dart';
import 'package:ppp/ui/widgets/fading_route.dart';
import 'package:ppp/ui/widgets/ppp_app_bars.dart';
import 'package:ppp/ui/widgets/slides/slide_widget_factory.dart';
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
      appBar: PppAppBar(),
      content: _buildContent(),
      bottomAppBar: PppBottomAppBar.colored(
        leftBottomBarIconButton: IconButton(
          icon: Icon(Icons.sort),
          onPressed: () {},
        ),
        rightBottomBarIconButton: IconButton(
          icon: Icon(Icons.add),
          onPressed: () {},
        ),
      ),
      fabBackgroundColor: ColorPalette.secondaryFloatingActionBarColor,
      fabIcon: Icon(Icons.edit),
      fabAction: () {
        final currentIndex = briefingBloc.currentPageIndex?.value;
        if (currentIndex == null) return;
        final slide = briefingBloc.slides?.value[currentIndex];
        if (slide == null) return;
        Navigator.of(context).push(
          FadingRoute(
            widget: EditSlideScreen(
              briefingName: briefingBloc.briefing.value?.name ?? '',
              slide: slide,
            ),
          ),
        );
      },
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          //decoration: BoxDecoration(border: Border.all(color: Colors.black26)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: StreamBuilder<Briefing>(
                stream: briefingBloc.briefing,
                builder: (context, briefingSnapshot) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        briefingSnapshot.data?.name?.toUpperCase() ?? '',
                        style: GoogleFonts.oswald(
                          fontWeight: FontWeight.w500,
                          fontSize: 16.0,
                        ),
                      ),
                      StreamBuilder<int>(
                        stream: briefingBloc.currentPageIndex,
                        builder: (context, snapshot) {
                          final slideNumber = (snapshot.data ?? 0) + 1;
                          final numberOfSlides =
                              briefingSnapshot.data?.numberOfSlides ?? 1;
                          final slidesWord =
                              numberOfSlides == 1 ? 'SLIDE' : 'SLIDES';
                          return Text(
                            '$slideNumber/$numberOfSlides $slidesWord',
                            style: GoogleFonts.oswald(
                              fontWeight: FontWeight.w200,
                              fontSize: 20.0,
                            ),
                          );
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 12.0, bottom: 24.0),
                        child: Divider(
                          color: ColorPalette.secondaryTextColor,
                        ),
                      ),
                    ],
                  );
                }),
          ),
        ),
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
