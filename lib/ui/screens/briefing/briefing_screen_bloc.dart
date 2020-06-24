import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:rxdart/rxdart.dart';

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
