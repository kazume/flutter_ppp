import 'dart:convert' show jsonDecode;
import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;
import 'package:path/path.dart' as p show basename;

import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';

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

  static Future<void> addImages(ImagesSlide addedSlide) async {
    for (final image in addedSlide.images) {
      final imgPath = image.imageFile?.path;
      if (imgPath != null) {
        final sourcePath = 'assets/standard_content/${p.basename(imgPath)}';
        await _copyFromAssets(sourcePath, image.imageFile!);
      }
    }
  }

  static Future<void> _copyFromAssets(String src, File dest) async {
    final data = await rootBundle.load(src);
    await dest.create(recursive: true);
    await dest.writeAsBytes(data.buffer.asUint8List());
  }
}
