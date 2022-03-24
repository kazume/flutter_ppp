import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
import 'package:ppp/ui/styles.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';

class BriefingScreen extends StatefulWidget {
  final int briefingId;

  BriefingScreen({Key? key, required this.briefingId}) : super(key: key);

  @override
  _BriefingScreenState createState() => _BriefingScreenState();
}

class _BriefingScreenState extends State<BriefingScreen> {
  final _pageController = PageController();
  late Repository _repository;
  late BriefingScreenBloc _briefingBloc;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream:
          _briefingBloc.slides.map((listOfSlides) => listOfSlides.length == 0),
      builder: (context, noSlidesSnapshot) {
        final bottomBarFrame = BottomBarFrame.briefing(
          appBar: PppAppBar(
            showLeading: true,
            actions: [
              IconButton(
                icon: Icon(PppIcons.ui_settings),
                onPressed: () {
                  final briefingId = _briefingBloc.briefing.value?.id;
                  if (briefingId != null) {
                    Navigator.of(context).push(
                      FadingRoute(
                        widget: EditBriefingScreen(briefingId: briefingId),
                      ),
                    );
                  } else {
                    throw Exception('briefingId can\'t be null');
                  }
                },
              )
            ],
          ),
          content: _buildContent(),
          bottomAppBar: PppBottomAppBar.colored(
            rightIconButton: noSlidesSnapshot.data == false
                ? IconButton(
                    icon: Icon(PppIcons.ui_manage_slides),
                    onPressed: () async {
                      final goToIndex = await Navigator.of(context).push(
                        FadingRoute(
                          widget:
                              ManageSlidesScreen(briefingId: widget.briefingId),
                        ),
                      );
                      // if index is an int, the user pushed to navigate to a
                      // specific page index
                      if (goToIndex is int) {
                        _pageController.jumpToPage(goToIndex);
                        _briefingBloc.setCurrentPageIndex(goToIndex);
                      }
                    },
                  )
                : null,
            leftIconButton: IconButton(
              icon: Icon(PppIcons.ui_add),
              onPressed: () => Navigator.of(context).push(
                FadingRoute(
                  widget: AddSlideScreen(briefingId: widget.briefingId),
                ),
              ),
            ),
          ),
          fabBackgroundColor: ColorPalette.briefingScreenFabColor,
          fabIcon: noSlidesSnapshot.data == false ? Icon(Icons.edit) : null,
          fabAction: () async {
            final currentIndex = _briefingBloc.currentPageIndex.value;
            final slide = _briefingBloc.slides.value[currentIndex];
            // await _repository.startEditOfSlide(slide);
            Navigator.of(context)
                .push(
                  FadingRoute(
                    widget: EditSlideScreen(slide),
                  ),
                )
                .then((_) => setState(
                    () {})); // TODO: check if setting state here (needed for images slide) breaks something else
          },
        );
        return Provider.value(
          value: bottomBarFrame,
          child: bottomBarFrame,
        );
      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _repository = Provider.of<Repository>(context);
    _briefingBloc = BriefingScreenBloc(
      repository: _repository,
      briefingId: widget.briefingId,
    );
    _briefingBloc.slides.listen((list) {
      // leave numberOfSlides null if list is null to ignore change from initial
      // loading
      final newNumberOfSlides = list.length;
      final prevNumberOfSlides = _briefingBloc.numberOfSlides;
      final currentPageIndex = _briefingBloc.currentPageIndex.value;
      if (prevNumberOfSlides == null) {
        _briefingBloc.numberOfSlides = newNumberOfSlides;
      } else {
        final lastPageIndex = _briefingBloc.lastPageIndex.value;
        if (newNumberOfSlides > _briefingBloc.numberOfSlides!) {
          // slide added - go to last page
          if (_pageController.hasClients) {
            _pageController.jumpToPage(lastPageIndex);
          }
          _briefingBloc.setCurrentPageIndex(lastPageIndex);
        } else if (newNumberOfSlides < prevNumberOfSlides) {
          // slide deleted - check if currentPageIndex valid
          if (prevNumberOfSlides >= currentPageIndex) {
            // if not: set to last page
            _briefingBloc.setCurrentPageIndex(lastPageIndex);
          }
        }
        _briefingBloc.numberOfSlides = newNumberOfSlides;
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _briefingBloc.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _pageController.addListener(
      () => _briefingBloc.setCurrentPageIndex(_pageController.page!.round()),
    );
  }

  Widget _buildContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        Expanded(
          child: StreamBuilder<List<Slide>>(
            stream: _briefingBloc.slides,
            builder: (context, snapshot) {
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return _buildNoSlidesContent();
              }

              return PageView(
                controller: _pageController,
                children: snapshot.data!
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
    String subtitle = I18n.of(context).slideWordNoSlides.toUpperCase();
    return StreamBuilder<String?>(
      stream: _briefingBloc.briefing.map((briefing) => briefing!.name),
      builder: (context, briefingSnapshot) {
        return StreamBuilder<int>(
          stream: _briefingBloc.slides.map((list) => list.length),
          builder: (context, slideNumberSnapshot) {
            final numberOfSlides = slideNumberSnapshot.data ?? 0;
            return StreamBuilder<int>(
              stream: _briefingBloc.currentPageIndex,
              builder: (context, pageIndexSnapshot) {
                final slideNumber = (pageIndexSnapshot.data ?? 0) + 1;
                if (numberOfSlides > 0) {
                  subtitle =
                      '${I18n.of(context).slideWordSingular.toUpperCase()} $slideNumber/$numberOfSlides';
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Container()),
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: kHorizontalContentPadding,
            ),
            child: SvgPicture.asset('assets/svg/lady.svg'),
          ),
        ),
        Expanded(child: Container()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: SvgPicture.asset('assets/svg/type_arrow.svg'),
        ),
        Container(height: kBottomNavigationBarHeight,),
      ],
    );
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
            style: nonEditableRobotoStyle,
          )
        ],
      ),
    );
  }
}

class BriefingScreenBloc {
  final Repository repository;
  final _briefing = BehaviorSubject<Briefing?>();
  final _slides = BehaviorSubject<List<Slide>>();
  final _currentPageIndex = BehaviorSubject.seeded(0);
  final _lastPageIndex = BehaviorSubject.seeded(0);
  late StreamSubscription _briefingWatcher;
  late StreamSubscription _slidesWatcher;

  // track number of slides to detect whether a slide got added or not
  // when the BLoC's slide number changes
  int? numberOfSlides;

  BriefingScreenBloc({required this.repository, required int briefingId}) {
    _briefingWatcher = repository
        .watchBriefing(briefingId)
        .listen((briefing) => _briefing.add(briefing));
    _slidesWatcher =
        repository.watchAllSlidesForBriefing(briefingId).listen((slides) {
      _slides.add(slides);
      _lastPageIndex.add(slides.length - 1);
    });
  }

  ValueStream<Briefing?> get briefing => _briefing.stream;

  ValueStream<int> get currentPageIndex => _currentPageIndex.stream;

  ValueStream<int> get lastPageIndex => _lastPageIndex.stream;

  ValueStream<List<Slide>> get slides => _slides.stream;

  void dispose() {
    _briefingWatcher.cancel();
    _slidesWatcher.cancel();
    _briefing.close();
    _slides.close();
    _currentPageIndex.close();
    _lastPageIndex.close();
  }

  void setCurrentPageIndex(int index) => _currentPageIndex.add(index);
}
