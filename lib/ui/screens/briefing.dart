import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/fading_route.dart';
import 'package:ppp/ui/elements/bottom_bar_frame.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/slide_screen_header.dart';
import 'package:ppp/ui/screens/add_slide.dart';
import 'package:ppp/ui/screens/edit_slide.dart';
import 'package:ppp/ui/screens/manage_slides.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';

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
        actions: [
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
          onPressed: () async {
            final slideAdded = await Navigator.of(context).push(
              FadingRoute(
                widget: AddSlideScreen(briefingId: widget.briefingId),
              ),
            );
            if (slideAdded == true) {
              // jump to last page
              // TODO: it seems the number of pages isn't updated yet when
              // returning here - works with jumpToPage(numberOfPages) but
              // would think it should be index numberOfPages - 1
              final numberOfPages = briefingBloc?.slides?.value?.length ?? 0;
              print('number of pages = $numberOfPages');
              pageController.jumpToPage(numberOfPages);
              briefingBloc.setCurrentPageIndex(numberOfPages.toDouble());
            }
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
    _slidesWatcher =
        repository.watchAllSlidesForBriefing(briefingId).listen((slides) {
      // TODO: added print to demonstrate slide change from Repo occurs after
      // returning from AddSlideScreen
      print('slides changed');
      _slides.add(slides);
    });
  }

  ValueStream<Briefing> get briefing => _briefing.stream;

  ValueStream<List<Slide>> get slides => _slides.stream;

  ValueStream<int> get currentPageIndex => _currentPageIndex.stream;

  void setCurrentPageIndex(double index) =>
      _currentPageIndex.add(index.round());

  void dispose() {
    _briefingWatcher.cancel();
    _slidesWatcher.cancel();
    _briefing.close();
    _slides.close();
    _currentPageIndex.close();
  }
}
