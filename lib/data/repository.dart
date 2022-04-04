import 'dart:async';

import 'package:ppp/data/management/standard_content.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/business_idea_slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/data/moor_db/moor_data_store.dart';
import 'package:rxdart/rxdart.dart';

class Repository {
  final MoorDataStore dataStore;
  List<StreamSubscription> _streamSubscriptions = [];

  Repository({required this.dataStore});

  // Briefings
  Future<List<Briefing>> allBriefings() => dataStore.getAllBriefings();

  ValueStream<List<Briefing?>> watchAllBriefings() {
    final stream = dataStore.watchAllBriefings();
    final valueStream = ValueConnectableStream(stream);
    _streamSubscriptions.add(valueStream.connect());
    return valueStream;
  }

  Future<Briefing?> createBriefing(String name, {DateTime? creationDate}) =>
      dataStore.createBriefing(name, creationDate);

  Future<Briefing?> getBriefing(int id) => dataStore.getBriefing(id);

  Stream<Briefing?> watchBriefing(int id) => dataStore.watchBriefing(id);

  Future<bool> deleteBriefing(int id) => dataStore.deleteBriefing(id);

  Future<bool> renameBriefing(int id, String newName) =>
      dataStore.renameBriefing(id, newName);

  // TODO: @CS implement COPY BRIEFING

  // Slides
  Stream<List<Slide>> watchAllSlidesForBriefing(int id) =>
      dataStore.watchAllSlidesForBriefing(id);

  Future<List<Slide>> getAllSlidesForBriefing(int id) =>
      dataStore.getAllSlidesForBriefing(id);

  Future<Slide> getSlideWithId(int id) => dataStore.getSlide(id);

  /// Needs to be awaited because it might need file operations to complete
  Future<Slide> addSlideForBriefing(int id, SlideType type, String name,
      [String? content]) async {
    if ((content == null) && (await StandardContent.existsFor(type))) {
      final standardSlide = StandardContent.of(type)!;

      final addedSlide = await dataStore.createSlide(
        id,
        name,
        type,
        content: standardSlide.content,
        data: standardSlide.data,
      );

      if (addedSlide is ImagesSlide) {
        await StandardContent.addImages(addedSlide);
        await updateSlide(addedSlide);
      }

      return addedSlide;
    }

    // TODO: cleanup
    switch (type) {
      case SlideType.Text:
        return dataStore.createSlide(
          id,
          name,
          SlideType.Text,
          content: content,
        );
      case SlideType.Chart:
        final data = SlideData.emptyChart();

        final chartSlide = dataStore.createSlide(
          id,
          name,
          SlideType.Chart,
          content: content,
          data: data,
        );

        return chartSlide;
      case SlideType.Images:
        return dataStore.createSlide(
          id,
          name,
          SlideType.Images,
          content: content,
        );
      case SlideType.Donut:
        final data = SlideData.emptyDonut();
        final donutSlide = dataStore.createSlide(
          id,
          name,
          type,
          content: content,
          data: data,
        );
        return donutSlide;
      case SlideType.SwotAnalysis:
        final swotSlide = dataStore.createSlide(id, name, type,
            data: SlideData.table(
                List.generate(4, (_) => HeaderAndContent('', null))));
        return swotSlide;
      case SlideType.BusinessIdeaPlan:
        final businessIdeaSlide = dataStore.createSlide(id, name, type,
            data: SlideData.table(
              BusinessIdeaSlide.topics
                  .map((e) => HeaderAndContent(e,
                      'As long as consumers have problems, they will always search for solutions. Don\'t just start another business, solve a real problem people actually have to increase your chances of success.'))
                  .toList(growable: false),
            ));
        return businessIdeaSlide;
//      case SlideType.Funnel:
//        final funnelSlide = dataStore.createSlide(id, name, type);
//        return funnelSlide;
//      case SlideType.Checklist:
//        final checklistSlide = dataStore.createSlide(id, name, type);
//        return checklistSlide;
      default:
        return dataStore.createSlide(id, name, type);
    }
  }

  // Future<bool> renameSlideWithId(int id, String to) =>
  //     dataStore.renameSlide(id, to);
  //
  // Future<bool> renameSlide(Slide slide, String to) =>
  //     dataStore.renameSlide(slide.id, to);
  //
  // Future<bool> updateSlideContent(int id, String to) =>
  //     dataStore.changeSlideContent(id, to);
  //
  // Future<bool> updateSlideContentOf(Slide slide, String to) =>
  //     dataStore.changeSlideContent(slide.id, to);
  //
  // Future<bool> updateSlideData(int id, SlideData data) =>
  //     dataStore.updateSlideData(id, data);
  //
  // Future<bool> updateSlideDataOf(Slide slide) =>
  //     dataStore.updateSlideData(slide.id, slide.data);

  Future<bool> updateSlide(Slide slide) => dataStore.updateSlide(slide);

  Future<bool> deleteSlideWithId(int id) => dataStore.deleteSlide(id);
  Future<bool> deleteSlide(Slide slide) => dataStore.deleteSlide(slide.id);
  Future<bool> undoLastSlideDelete() => dataStore.undoLastSlideDelete();

  Future<void> moveSlide(Slide slide, int from, int to) =>
      dataStore.moveSlide(slide.briefingId, slide.id, from, to);

  // // possible discard (undo 'light')
  // Future<void> startEditOfSlide(Slide slide) =>
  //     dataStore.startEditOfSlide(slide.id);

  // Future<void>? discardEditOfSlide(Slide slide) =>
  //     dataStore.discardEditOfSlide(slide.id);

  // Future<void>? commitEditOfSlide(Slide slide) =>
  //     dataStore.commitEditOfSlide(slide.id);

  // housekeeping
  Future<void> doDataHousekeeping() async {
    await dataStore.cleanUpSlideBackups();
  }

  final _saveEnabled = BehaviorSubject.seeded(true);
  ValueStream<bool> get isSaveEnabled => _saveEnabled.stream;
  void setSaveEnabled(bool enabled) => _saveEnabled.add(enabled);

  // cleanup
  void dispose() {
    for (final subscription in _streamSubscriptions) {
      subscription.cancel();
    }
  }
}
