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
    if (!(data?.hasTable == true)) {
      return [];
    }
    return data.tableRows
        .map((row) => ImageWithDescription(File(row.content), row.header))
        .toList();
  }

  void moveImage({@required int from, @required int to}) {
    data.moveRow(from: from, to: to);
  }

  ImageWithDescription addImage(
      {@required File image, @required String description}) {
    data.addRow(description, image.absolute.path);
    return ImageWithDescription(image, description);
  }

  void removeImageAt(int index) {
    final file = File(data.tableRows[index].content);
    data.deleteRow(index);
    file.delete().then(
          (value) => print('File $file deleted.'),
          onError: (err) => print('couldn\'t delete $file, because $err'),
        );
  }

  void setDescriptionAt(int position, String description) {
    data.tableRows[position].header = description;
  }

  void setImageAt(int position, File image) {
    final oldFile = File(data.tableRows[position].content);
    oldFile.delete().then(
          (value) => print('File $oldFile deleted.'),
          onError: (err) => print('couldn\'t delete $oldFile, because $err'),
        );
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
