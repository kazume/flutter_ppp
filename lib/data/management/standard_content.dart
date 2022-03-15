import 'dart:convert' show jsonDecode;
import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart' as p show basename, dirname, join;
import 'package:path_provider/path_provider.dart';
import 'package:ppp/data/model/briefing.dart';

import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:uuid/uuid.dart';

class StandardContent {
  static List<Slide>? _slides;

  static Future<void> _loadData() async {
    final json = await rootBundle.loadString('assets/standard_content/s.json',
        cache: false);
    Iterable slidesIterable = jsonDecode(json);
    _slides = slidesIterable.map((e) => Slide.fromJson(e)).toList();
  }

  static Future<bool> existsFor(SlideType? type) async {
    if (_slides == null) {
      await _loadData();
    }

    for (final slide in _slides!) {
      if (slide.type == type) {
        return true;
      }
    }

    return false;
  }

  static Slide? of(SlideType? type) {
    for (final slide in _slides!) {
      if (slide.type == type) return slide;
    }
    return null;
  }

  static Future<void> addImages(
    ImagesSlide addedSlide, {
    String assetPath = 'standard_content',
  }) async {
    final uuid = Uuid();
    for (int i = 0; i < addedSlide.images.length; i++) {
      final image = addedSlide.images[i];
      final imgPath = image.imageFile?.path;
      if (imgPath != null) {
        final basename = '${uuid.v4()}.png';
        final newImg = File(p.join(p.dirname(imgPath), basename));
        final sourcePath = 'assets/$assetPath/${p.basename(imgPath)}';
        await _copyFromAssets(sourcePath, newImg);
        addedSlide.setImageAt(i, basename);
      }
    }
  }

  static Future<void> _copyFromAssets(String src, File dest) async {
    final data = await rootBundle.load(src);
    await dest.create(recursive: true);
    await dest.writeAsBytes(data.buffer.asUint8List());
  }

  static Future<void> addSampleBriefing(Repository repository) async {
    final b = await rootBundle.loadString('assets/sample_briefing/b.json');
    final s = await rootBundle.loadString('assets/sample_briefing/s.json');

    final briefing = Briefing.fromJson(jsonDecode(b));
    Iterable slidesIterable = jsonDecode(s);
    final slides = slidesIterable.map((e) => Slide.fromJson(e)).toList();

    final newBriefing = await repository.createBriefing(
      briefing.name,
      creationDate: briefing.createdAt,
    );

    final documentsDirectory = await getApplicationDocumentsDirectory();
    await Directory(p.join(documentsDirectory.path, newBriefing!.id.toString()))
        .create();

    for (final slide in slides) {
      Slide newSlide = await repository.addSlideForBriefing(
          newBriefing.id, slide.type, slide.name, slide.content ?? '');
      newSlide.data = slide.data;
      newSlide.lastEdit = slide.lastEdit;

      if (newSlide.type == SlideType.Images) {
        final imagesSlide = newSlide as ImagesSlide;
        await addImages(imagesSlide, assetPath: 'sample_briefing');
      }

      await repository.updateSlide(newSlide);
    }
  }
}
