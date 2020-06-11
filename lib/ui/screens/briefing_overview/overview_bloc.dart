import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/repository.dart';
import 'package:rxdart/rxdart.dart';

class OverviewBloc {
  final _briefings = BehaviorSubject<List<Briefing>>();
  final Repository repository;

  OverviewBloc(this.repository) {
    repository
        .watchAllBriefings()
        .listen((briefingList) => _briefings.add(briefingList));
  }

  ValueStream<List<Briefing>> get briefings => _briefings.stream;

  void dispose() {
    _briefings.close();
  }
}
