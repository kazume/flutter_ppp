import 'dart:io';

import 'package:drift/native.dart';
import 'package:drift/drift.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/data/moor_db/adapters.dart';
import 'package:ppp/data/moor_db/database.dart' as db;

class MoorDataStore {
  late db.Database _db;

  late Directory _documentsDir;

  final bool? enableDiscard;

  MoorDataStore.inMemory({bool logSql = false, this.enableDiscard}) {
    _db = db.Database(NativeDatabase.memory(logStatements: logSql));
    getApplicationDocumentsDirectory().then((value) => _documentsDir = value);
  }

  MoorDataStore.withFile(String fileName,
      {bool logSql = false, this.enableDiscard = false}) {
    //print('loading DB "$fileName"');
    _db = db.Database(_openConnection(fileName, logStatements: logSql));
  }

  //MoorDataStore._() : enableDiscard = false;

  Future<bool> changeSlideContent(int id, String content) =>
      _db.slidesDao.changeContent(id, content);

  Future<void> cleanUpSlideBackups() async {
    await _wipeDeletedImages();
    await _db.slidesDao.wipeSlideBackups();
    return null;
  }

  Future<void>? commitEditOfSlide(int? id) => null;

  // TODO: update all briefing calls to include the stats!

  Future<Briefing?> createBriefing(String name,
      [DateTime? creationDate]) async {
    final insertedId = await _db.briefingsDao.create(name, creationDate);
    final dbBriefing = await _db.briefingsDao.get(insertedId);
    return fromDatabase(dbBriefing);
  }

  Future<Slide> createSlide(int briefingId, String name, SlideType type,
      {String? content, SlideData? data}) async {
    final insertId = await _db.slidesDao.create(
      briefingId,
      type,
      name,
      content: content,
      data: data ?? ((type != SlideType.Text) ? SlideData.empty() : null),
    );
    final dbSlide = await _db.slidesDao.get(insertId);
    return slideFromDatabase(dbSlide, _documentsDir);
  }

  Future<bool> _deleteBriefingDirectory(int id) async {
    final dir = Directory(p.join(_documentsDir.path, '$id'));
    if (await dir.exists()) {
      try {
        await dir.delete(recursive: true);
        return true;
      } on Exception {
        return false;
      }
    }
    return false;
  }

  Future<bool> deleteBriefing(int id) async {
    final success = await _db.briefingsDao.remove(id);
    if (success) {
      await _deleteBriefingDirectory(id);
    }
    return success;
  }

  Future<void> _wipeDeletedImages() async {
    final deletedImgSlides = (await _db.slidesDao.getImageSlidesMarkedDeleted())
        .map((e) => slideFromDatabase(e, _documentsDir));
    for (final slide in deletedImgSlides) {
      if (slide is ImagesSlide) {
        var numImages = slide.images.length;
        while (numImages-- > 0) {
          slide.removeImageAt(0);
        }
        await slide.commit();
      }
    }
  }

  Future<bool> deleteSlide(int id) async {
    await _wipeDeletedImages();
    return _db.slidesDao.remove(id);
  }

  Future<bool> undoLastSlideDelete() => _db.slidesDao.undoLastSlideDelete();

  Future<void>? discardEditOfSlide(int id) =>
      enableDiscard! ? _db.slidesDao.discardEdit(id) : null;

  Future<List<Briefing>> getAllBriefings() async {
    final dbBriefings = await _db.briefingsDao.getAll();
    final mapped = dbBriefings
        .map((e) => fromDatabase(e))
        .where((element) => element != null)
        .map((e) => e as Briefing)
        .toList();
    return mapped;
  }

  Future<List<Slide>> getAllSlidesForBriefing(int id) async {
    final dbSlides = await _db.slidesDao.getAllForBriefing(id);
    return dbSlides.map((s) => slideFromDatabase(s, _documentsDir)).toList();
  }

  Future<Briefing?> getBriefing(int id) async {
    return fromDatabase(await _db.briefingsDao.get(id));
  }

  Future<Slide> getSlide(int id) async =>
      slideFromDatabase(await _db.slidesDao.get(id), _documentsDir);

  Future<void> moveSlide(int briefingId, int slideId, int oldPos, int newPos) =>
      _db.slidesDao.move(briefingId, slideId, oldPos, newPos);

  Future<bool> renameBriefing(int id, String newName) =>
      _db.briefingsDao.rename(id, newName);

  Future<bool> renameSlide(int id, String toName) =>
      _db.slidesDao.rename(id, toName);

  Future<void> startEditOfSlide(int id) => _db.slidesDao.doBackup(id);

  Future<bool> updateSlideData(int id, SlideData? data) =>
      _db.slidesDao.updateData(id, data);

  Future<bool> updateSlide(Slide slide) =>
      _db.slidesDao.updateSlide(slideToDatabase(slide));

  Stream<List<Briefing?>> watchAllBriefings() {
    final dbBriefings = _db.briefingsDao.watchAllWithStats();
    final mapped =
        dbBriefings.map((list) => list.map((e) => fromDatabase(e)).toList());
    return mapped;
  }

  Stream<List<Slide>> watchAllSlidesForBriefing(int id) =>
      _db.slidesDao.watchAllForBriefing(id).map((list) =>
          list.map((s) => slideFromDatabase(s, _documentsDir)).toList());

  Stream<Briefing?> watchBriefing(int id) {
    return _db.briefingsDao.watchWithStats(id).map((e) => fromDatabase(e));
  }

  // housekeeping
  LazyDatabase _openConnection(String fileName, {bool logStatements = false}) {
    // the LazyDatabase util lets us find the right location for the file async.
    return LazyDatabase(() async {
      // put the database file, called db.sqlite here, into the documents folder
      // for your app.
      final dbFolder = await getApplicationDocumentsDirectory();
      _documentsDir = dbFolder; // TODO: check if this is 'ok to do'
      final file = File(p.join(dbFolder.path, fileName));
      //print('DB is at ${file.path}');
      return NativeDatabase(file, logStatements: logStatements);
    });
  }
}
