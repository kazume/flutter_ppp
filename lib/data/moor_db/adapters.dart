import 'dart:io';

import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/business_idea_slide.dart';
import 'package:ppp/data/model/slides/chart_slide.dart';
import 'package:ppp/data/model/slides/checklist_slide.dart';
import 'package:ppp/data/model/slides/donut_slide.dart';
import 'package:ppp/data/model/slides/funnel_slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/data/model/slides/journey_slide.dart';
import 'package:ppp/data/model/slides/minimum_viable_product_slide.dart';
import 'package:ppp/data/model/slides/personas_slide.dart';
import 'package:ppp/data/model/slides/swot_analysis_slide.dart';
import 'package:ppp/data/model/slides/table_slide.dart';
import 'package:ppp/data/model/slides/text_slide.dart';
import 'package:ppp/data/model/slides/timeline_slide.dart';
import 'package:ppp/data/moor_db/database.dart' as db;
import 'package:drift/drift.dart' as db show Value;

Briefing? fromDatabase(dynamic briefing) {
  if (briefing != null) {
    if (briefing is db.Briefing) return fromDatabaseBriefing(briefing);
    if (briefing is db.BriefingWithStats)
      return fromDatabaseBriefingWithStats(briefing);
  }

  return null;
}

Briefing fromDatabaseBriefing(db.Briefing briefing) {
  var b =
      Briefing(id: briefing.id, name: briefing.name, starred: briefing.starred);

  b.lastEdit = briefing.lastEdit;
  b.createdAt = briefing.created;
  return b;
}

Briefing fromDatabaseBriefingWithStats(db.BriefingWithStats briefingWithStats) {
  var briefing = fromDatabaseBriefing(briefingWithStats.briefing);

  if ((briefingWithStats.lastEdit?.millisecondsSinceEpoch ?? 0) >
      briefing.lastEdit!.millisecondsSinceEpoch) {
    briefing.lastEdit = briefingWithStats.lastEdit;
  }
  briefing.numberOfSlides = briefingWithStats.slidesCount;

  return briefing;
}

db.SlidesCompanion slideToDatabase(Slide slide) => db.SlidesCompanion(
      id: db.Value(slide.id),
      briefing: db.Value(slide.briefingId),
      type: db.Value(slide.type),
      name: db.Value(slide.name),
      content: db.Value(slide.content),
      data: db.Value(slide.data),
      sortPosition: slide.sortPosition != null
          ? db.Value(slide.sortPosition!)
          : db.Value.absent(),
    );

Slide slideFromDatabase(db.Slide slide, Directory documentsDirectory) {
  Slide s;
  switch (slide.type) {
    case SlideType.Text:
      s = TextSlide(id: slide.id, briefingId: slide.briefing, name: slide.name);
      break;
    case SlideType.Chart:
      s = ChartSlide(
          id: slide.id, briefingId: slide.briefing, name: slide.name);
      break;
    case SlideType.Images:
      s = ImagesSlide(
          id: slide.id,
          briefingId: slide.briefing,
          name: slide.name,
          documentsDirectory: documentsDirectory);
      break;
    case SlideType.Donut:
      s = DonutSlide(
          id: slide.id, briefingId: slide.briefing, name: slide.name);
      break;
    case SlideType.Funnel:
      s = FunnelSlide(
          id: slide.id, briefingId: slide.briefing, name: slide.name);
      break;
    case SlideType.Checklist:
      s = ChecklistSlide(
          id: slide.id, briefingId: slide.briefing, name: slide.name);
      break;
    case SlideType.Personas:
      s = PersonasSlide(
          id: slide.id, briefingId: slide.briefing, name: slide.name);
      break;
    case SlideType.Table:
      s = TableSlide(
          id: slide.id, briefingId: slide.briefing, name: slide.name);
      break;
    case SlideType.Timeline:
      s = TimelineSlide(
          id: slide.id, briefingId: slide.briefing, name: slide.name);
      break;
    case SlideType.MinimumViableProduct:
      s = MinimumViableProductSlide(
          id: slide.id, briefingId: slide.briefing, name: slide.name);
      break;
    case SlideType.SwotAnalysis:
      s = SwotAnalysisSlide(
          id: slide.id, briefingId: slide.briefing, name: slide.name);
      break;
    case SlideType.BusinessIdeaPlan:
      s = BusinessIdeaSlide(
          id: slide.id, briefingId: slide.briefing, name: slide.name);
      break;
    case SlideType.Journey:
      s = JourneySlide(
          id: slide.id, briefingId: slide.briefing, name: slide.name);
      break;
    default:
      s = Slide(
          id: slide.id,
          briefingId: slide.briefing,
          name: slide.name,
          type: slide.type);
  }
  s.content = slide.content;
  s.sortPosition = slide.sortPosition;
  s.lastEdit = slide.lastEdit;
  s.data = slide.data;
  return s;
}
