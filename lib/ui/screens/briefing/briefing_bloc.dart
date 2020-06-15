import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:rxdart/rxdart.dart';

class BriefingBloc {
  final Repository repository;
  final _briefing = BehaviorSubject<Briefing>();
  final _slides = BehaviorSubject.seeded(List<Slide>());

  BriefingBloc({@required this.repository, @required int briefingId}) {
    repository
        .getBriefing(briefingId)
        .then((briefing) => _briefing.add(briefing));
    repository
        .watchAllSlidesForBriefing(briefingId)
        .listen((slides) => _slides.add(slides));
  }

  ValueStream<Briefing> get briefing => _briefing.stream;

  ValueStream<List<Slide>> get slides => _slides.stream;

  void dispose() {
    _briefing.close();
    _slides.close();
  }
}
