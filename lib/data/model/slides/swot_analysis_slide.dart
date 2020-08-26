import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';

class SwotAnalysisSlide extends Slide {
  SwotAnalysisSlide({
    @required int id,
    @required int briefingId,
    @required String name,
  }) : super(
          id: id,
          briefingId: briefingId,
          type: SlideType.SwotAnalysis,
          name: name,
        );

  String get opportunities => data.tableRows[2].header;
  set opportunities(String s) => data.tableRows[2].header = s;
  String get strengths => data.tableRows[0].header;
  set strengths(String s) => data.tableRows[0].header = s;
  String get threats => data.tableRows[3].header;
  set threats(String s) => data.tableRows[3].header = s;
  String get weaknesses => data.tableRows[1].header;
  set weaknesses(String s) => data.tableRows[1].header = s;
}
