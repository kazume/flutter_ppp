import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/fading_route.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/bottom_bar_frame.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/slide_screen_header.dart';
import 'package:ppp/ui/screens/add_slide.dart';
import 'package:ppp/ui/screens/edit_briefing.dart';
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

class BriefingScreenBloc {
  final Repository repository;
  final _briefing = BehaviorSubject<Briefing>();
  final _slides = BehaviorSubject<List<Slide>>();
  final _currentPageIndex = BehaviorSubject.seeded(0);
  StreamSubscription _briefingWatcher;
  StreamSubscription _slidesWatcher;

  BriefingScreenBloc({@required this.repository, @required int briefingId}) {
    _briefingWatcher = repository
        .watchBriefing(briefingId)
        .listen((briefing) => _briefing.add(briefing));
    _slidesWatcher =
        repository.watchAllSlidesForBriefing(briefingId).listen((slides) {
      _slides.add(slides);
    });
  }

  ValueStream<Briefing> get briefing => _briefing.stream;

  ValueStream<int> get currentPageIndex => _currentPageIndex.stream;

  ValueStream<List<Slide>> get slides => _slides.stream;

  void dispose() {
    _briefingWatcher.cancel();
    _slidesWatcher.cancel();
    _briefing.close();
    _slides.close();
    _currentPageIndex.close();
  }

  void setCurrentPageIndex(int index) => _currentPageIndex.add(index);
}

class _BriefingScreenState extends State<BriefingScreen> {
  final pageController = PageController();
  Repository repository;
  BriefingScreenBloc briefingBloc;

  // track number of slides to detect whether a slide got added or not
  // when the BLoC's slide number changes
  int numberOfSlides;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
        stream: briefingBloc.slides.map((list) => list.length == 0),
        builder: (context, noSlidesSnapshot) {
          return BottomBarFrame.colored(
            appBar: PppAppBar(
              actions: [
                IconButton(
                  icon: Icon(PppIcons.ui_settings),
                  onPressed: () => Navigator.of(context).push(
                    FadingRoute(
                      widget: EditBriefingScreen(
                        briefing: briefingBloc.briefing.value,
                      ),
                    ),
                  ),
                )
              ],
            ),
            content: _buildContent(),
            bottomAppBar: PppBottomAppBar.colored(
              leftBottomBarIconButton: noSlidesSnapshot.data == false
                  ? IconButton(
                      icon: Icon(PppIcons.ui_manage_slides),
                      onPressed: () async {
                        final index = await Navigator.of(context).push(
                          FadingRoute(
                            widget: ManageSlidesScreen(
                                briefingId: widget.briefingId),
                          ),
                        );
                        // TODO: page index is not updated when deleting the last item
                        // while being on that item in the pageview
                        print('index = $index');
                        if (index is int) {
                          pageController.jumpToPage(index);
                          briefingBloc.setCurrentPageIndex(index);
                        }
                      },
                    )
                  : null,
              rightBottomBarIconButton: IconButton(
                icon: Icon(PppIcons.ui_add),
                onPressed: () => Navigator.of(context).push(
                  FadingRoute(
                    widget: AddSlideScreen(briefingId: widget.briefingId),
                  ),
                ),
              ),
            ),
            fabBackgroundColor: ColorPalette.secondaryFloatingActionBarColor,
            fabIcon: noSlidesSnapshot.data == false ? Icon(Icons.edit) : null,
            fabAction: () async {
              final numberOfSlides = briefingBloc.slides?.value?.length ?? 0;
              if (numberOfSlides == 0) return;
              final currentIndex = briefingBloc.currentPageIndex?.value ?? 0;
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
        });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    repository = Provider.of<Repository>(context);
    briefingBloc = BriefingScreenBloc(
      repository: repository,
      briefingId: widget.briefingId,
    );
    briefingBloc.slides.listen((list) {
      // leave numberOfSlides null if list is null to ignore change from initial
      // loading
      final newNumberOfSlides = list?.length;
      if (numberOfSlides == null) {
        numberOfSlides = newNumberOfSlides;
      } else {
        final lastPageIndex = (briefingBloc.slides?.value?.length ?? 1) - 1;
        // slide added - go to last page
        if (newNumberOfSlides > numberOfSlides) {
          if (pageController.hasClients) {
            pageController.jumpToPage(lastPageIndex);
          }
          briefingBloc.setCurrentPageIndex(lastPageIndex);
        }
        numberOfSlides = newNumberOfSlides;
      }
    });
  }

  @override
  void dispose() {
    pageController.dispose();
    briefingBloc.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    pageController.addListener(
      () => briefingBloc.setCurrentPageIndex(pageController.page.round()),
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        Expanded(
          child: StreamBuilder<List<Slide>>(
            stream: briefingBloc.slides,
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data.isEmpty) {
                return _buildNoSlidesContent();
              }
              return PageView(
                controller: pageController,
                children: snapshot.data
                    .map((slide) =>
                        SlideWidgetFactory.getWidgetFor(slide: slide))
                    .toList(),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return StreamBuilder<String>(
      stream: briefingBloc.briefing.map((briefing) => briefing.name),
      builder: (context, briefingSnapshot) {
        return StreamBuilder<int>(
          stream: briefingBloc.slides.map((list) => list.length),
          builder: (context, slideNumberSnapshot) {
            final numberOfSlides = slideNumberSnapshot.data ?? 0;
            return StreamBuilder<int>(
              stream: briefingBloc.currentPageIndex,
              builder: (context, pageIndexSnapshot) {
                String subtitle =
                    I18n.of(context).noSlidesSubtitle?.toUpperCase() ??
                        'NO SLIDES';
                final slideNumber = (pageIndexSnapshot.data ?? 0) + 1;
                if (numberOfSlides > 0) {
                  subtitle = 'SLIDE $slideNumber/$numberOfSlides';
                }
                return SlideScreenHeader(
                  briefingName: briefingSnapshot.data?.toUpperCase() ?? '',
                  subtitle: subtitle,
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildNoSlidesContent() {
    return Padding(
      padding:
          const EdgeInsets.symmetric(horizontal: kHorizontalContentPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            I18n.of(context).addFirstSlideTitle.toUpperCase(),
            style: GoogleFonts.oswald(
              fontSize: 22.0,
              fontWeight: FontWeight.w300,
            ),
          ),
          VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
          Text(
            I18n.of(context).addFirstSlideContent,
            style: GoogleFonts.roboto(
              fontSize: 14.0,
            ),
          )
        ],
      ),
    );
  }
}
