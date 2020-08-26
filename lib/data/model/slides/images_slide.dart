import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:uuid/uuid.dart';

Future<String> getNameOfPickedAndProcessedImageFor(ImagesSlide slide) async {
  final imagePicker = ImagePicker();
  final pickedFile = await imagePicker.getImage(source: ImageSource.gallery);
  if (pickedFile != null) {
    //var start = Timeline.now;
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final uuid = Uuid().v4();

    final briefingDirectoryName =
        p.join(documentsDirectory.path, slide.briefingId.toString());
    final briefingDirectory = Directory(briefingDirectoryName);
    if (!await briefingDirectory.exists()) {
      await briefingDirectory.create(recursive: true);
    }
    //print('dir set up ${Timeline.now - start} ms');
    //start = Timeline.now;

    final picked = File(pickedFile.path);
    final image = img.decodeImage(await picked.readAsBytes());
    //print('file read  ${Timeline.now - start} ms');
    //start = Timeline.now;

    final resizedImage = (image.width > image.height)
        ? img.copyResize(
            image,
            height: 300,
          )
        : img.copyResize(
            image,
            width: 300,
          );

    //print('resized    ${Timeline.now - start} ms');
    //start = Timeline.now;

    final processedImagePath = p.join(briefingDirectoryName, '$uuid.png');
    final processedImage = File(processedImagePath);
    await processedImage.writeAsBytes(img.encodePng(resizedImage));

    //print('written    ${Timeline.now - start} ms');
    //start = Timeline.now;

    picked.delete();

    return p.basename(processedImagePath);
  }

  return null;
}

class ImagesSlide extends Slide {
  final Directory documentsDirectory;

  ImagesSlide(
      {@required int id,
      @required int briefingId,
      @required String name,
      @required this.documentsDirectory})
      : super(
            id: id, briefingId: briefingId, type: SlideType.Images, name: name);

  @override
  String get editHint => 'arrange, tap to type, swipe to delete';

  List<ImageWithDescription> get images {
    if (!(data?.hasTable == true)) {
      return [];
    }
    return data.tableRows
        .map((row) => ImageWithDescription(
            (row.content != null) ? File(_fullFilePath(row.content)) : null,
            row.header))
        .toList();
  }

  ImageWithDescription addImage(
      {@required String image, @required String description}) {
    data.addRow(description, image);
    return ImageWithDescription(
        (image != null) ? File(_fullFilePath(image)) : null, description);
  }

  void moveImage({@required int from, @required int to}) {
    data.moveRow(from: from, to: to);
  }

  void removeImageAt(int index) {
    final file = File(_fullFilePath(data.tableRows[index].content));
    data.deleteRow(index);
    file.delete().then(
          (value) => print('File $file deleted.'),
          onError: (err) => print('couldn\'t delete $file, because $err'),
        );
  }

  void setDescriptionAt(int position, String description) {
    data.tableRows[position].header = description;
  }

  void setImageAt(int position, String image) {
    final oldFilename = data.tableRows[position].content;
    if (oldFilename != null) {
      final oldFile = File(_fullFilePath(oldFilename));
      oldFile.delete().then(
            (value) => print('File $oldFile deleted.'),
            onError: (err) => print('couldn\'t delete $oldFile, because $err'),
          );
    }
    data.tableRows[position].content = image;
  }

  _fullFilePath(String filename) =>
      p.join(documentsDirectory.path, briefingId.toString(), filename);
}

class ImageWithDescription {
  final File imageFile;
  final String description;

  ImageWithDescription(this.imageFile, this.description);

  @override
  String toString() => 'ImageWithDescription($imageFile, $description)';
}
