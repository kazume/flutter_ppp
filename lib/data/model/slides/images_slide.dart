import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:ppp/data/model/slide.dart';

class ImagesSlide extends Slide {
  ImagesSlide(
      {@required int id, @required int briefingId, @required String name})
      : super(
            id: id, briefingId: briefingId, type: SlideType.Images, name: name);

  @override
  String get editHint => 'arrange, tap to type, swipe to delete';

  List<ImageWithDescription> get images {
    if (!data.hasTable) {
      return [];
    }
    return data.tableRows
        .map((row) => ImageWithDescription(File(row.content), row.header))
        .toList();
  }

  void moveImage({@required int from, @required int to}) {
    final element = data.tableRows.removeAt(from);
    if (to < from) {
      data.tableRows.insert(to, element);
    } else {
      data.tableRows.insert(to - 1, element);
    }
  }

  ImageWithDescription add(
      {@required File image, @required String description}) {
    if (!data.hasTable) {
      data.tableRows = [];
    }
    data.tableRows.add(HeaderAndContent(description, image.absolute.path));
    return ImageWithDescription(image, description);
  }

  void removeImageAt(int position) {
    data.tableRows.removeAt(position);
    if (data.tableRows.isEmpty) {
      data.tableRows = null;
    }
  }

  void setDescriptionAt(int position, String description) {
    data.tableRows[position].header = description;
  }

  void setImageAt(int position, File image) {
    data.tableRows[position].content = image.absolute.path;
  }
}

class ImageWithDescription {
  final File imageFile;
  final String description;

  ImageWithDescription(this.imageFile, this.description);

  @override
  String toString() => 'ImageWithDescription($imageFile, $description)';
}
