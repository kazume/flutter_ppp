import 'dart:async';
import 'dart:ffi';

import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/moor_db/moor_data_store.dart';
import 'package:rxdart/rxdart.dart';

class Repository {
  final MoorDataStore dataStore;
  List<StreamSubscription> _streamSubscriptions = List();

  Repository({@required this.dataStore});

  // Briefings
  Future<List<Briefing>> allBriefings() => dataStore.getAllBriefings();

  ValueStream<List<Briefing>> watchAllBriefings() {
    final stream = dataStore.watchAllBriefings();
    final valueStream = ValueConnectableStream(stream);
    _streamSubscriptions.add(valueStream.connect());
    return valueStream;
  }

  Future<Briefing> createBriefing(String name) =>
      dataStore.createBriefing(name);

  Future<Briefing> getBriefing(int id) => dataStore.getBriefing(id);

  Stream<Briefing> watchBriefing(int id) => dataStore.watchBriefing(id);

  Future<bool> deleteBriefing(int id) => dataStore.deleteBriefing(id);

  Future<bool> renameBriefing(int id, String newName) =>
      dataStore.renameBriefing(id, newName);

  // Slides
  Stream<List<Slide>> watchAllSlidesForBriefing(int id) =>
      dataStore.watchAllSlidesForBriefing(id);

  Future<List<Slide>> getAllSlidesForBriefing(int id) =>
      dataStore.getAllSlidesForBriefing(id);

  Future<Slide> getSlideWithId(int id) => dataStore.getSlide(id);

  Future<Slide> addSlideForBriefing(int id, SlideType type, String name,
      [String content]) {
    switch (type) {
      case SlideType.Text:
        return dataStore.createSlide(id, name, SlideType.Text,
            content:
                content /*??
                '${LoremText().paragraph(20)}\n\n${LoremText().paragraph(30)}'*/
            );
      case SlideType.Chart:
        final data = SlideData.chart([
          '2000',
          '2001',
          '2002',
        ], [
          'series 1',
          'series 2',
        ], [
          [1, 4, 6],
          [1, 8, 2],
        ]);

        final chartSlide = dataStore.createSlide(
          id,
          name,
          SlideType.Chart,
          content: content,
          data: data,
        );

        return chartSlide;
      case SlideType.Images:
        return dataStore.createSlide(id, name, SlideType.Images,
            content: content ?? '');
      case SlideType.Donut:
        final data = SlideData.chart([
          'work',
          'play'
        ], [
          'donut'
        ], [
          [8, 3]
        ]);
        final donutSlide =
            dataStore.createSlide(id, name, type, content: content, data: data);
        return donutSlide;
//      case SlideType.Funnel:
//        final funnelSlide = dataStore.createSlide(id, name, type);
//        return funnelSlide;
//      case SlideType.Checklist:
//        final checklistSlide = dataStore.createSlide(id, name, type);
//        return checklistSlide;
      case SlideType.SwotAnalysis:
        final swotSlide = dataStore.createSlide(id, name, type,
            data: SlideData.table(
                List.generate(4, (_) => HeaderAndContent(null, null))));
        return swotSlide;
      default:
        return dataStore.createSlide(id, name, type);
    }
  }

  Future<bool> renameSlideWithId(int id, String to) =>
      dataStore.renameSlide(id, to);

  Future<bool> renameSlide(Slide slide, String to) =>
      dataStore.renameSlide(slide.id, to);

  Future<bool> updateSlideContent(int id, String to) =>
      dataStore.changeSlideContent(id, to);

  Future<bool> updateSlideContentOf(Slide slide, String to) =>
      dataStore.changeSlideContent(slide.id, to);

  Future<bool> updateSlideData(int id, SlideData data) =>
      dataStore.updateSlideData(id, data);

  Future<bool> updateSlideDataOf(Slide slide) =>
      dataStore.updateSlideData(slide.id, slide.data);

  Future<bool> deleteSlideWithId(int id) => dataStore.deleteSlide(id);

  Future<bool> deleteSlide(Slide slide) => dataStore.deleteSlide(slide.id);

  Future<void> moveSlide(Slide slide, int from, int to) =>
      dataStore.moveSlide(slide.briefingId, slide.id, from, to);

  // possible discard (undo 'light')
  Future<void> startEditOfSlide(Slide slide) =>
      dataStore.startEditOfSlide(slide.id);

  Future<void> discardEditOfSlide(Slide slide) =>
      dataStore.discardEditOfSlide(slide.id);

  Future<void> commitEditOfSlide(Slide slide) =>
      dataStore.commitEditOfSlide(slide.id);

  // housekeeping
  Future<void> doDatabaseHousekeeping() async {
    await dataStore.cleanUpSlideBackups();
  }

  // cleanup
  void dispose() {
    for (final subscription in _streamSubscriptions) {
      subscription.cancel();
    }
  }
}
