import 'dart:convert' show jsonDecode;

import 'package:flutter/services.dart' show rootBundle;

import 'package:ppp/data/model/slide.dart';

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
}
