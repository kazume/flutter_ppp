import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:uuid/uuid.dart';

Future<String?> getNameOfPickedAndProcessedImageFor(
  ImagesSlide slide, {
  Function(String)? processingCompleteCallback,
}) async {
  final imagePicker = ImagePicker();
  final pickedFile = await imagePicker.pickImage(
    source: ImageSource.gallery,
  );
  if (pickedFile != null) {
    final documentsDirectory = await getApplicationDocumentsDirectory();
    final uuid = Uuid().v4();

    final briefingDirectoryName =
        p.join(documentsDirectory.path, slide.briefingId.toString());
    final briefingDirectory = Directory(briefingDirectoryName);
    if (!await briefingDirectory.exists()) {
      await briefingDirectory.create(recursive: true);
    }

    final picked = File(pickedFile.path);
    final processedImagePath = p.join(briefingDirectoryName, '$uuid.png');

    final processedImage = File(processedImagePath);
    if (processingCompleteCallback != null) {
      // Future.delayed(Duration(milliseconds: 100)).then((_) => picked
      //         .readAsBytes()
      //         .then((bytes) => img.decodeImage(bytes))
      //         .then((image) => img.copyResizeCropSquare(
      //               image!,
      //               _shorterSideResizedLength,
      //             ))
      //         .then(
      //             (image) => processedImage.writeAsBytes(img.encodePng(image)))
      //         .then((_) {
      //       picked.delete();
      //       processingCompleteCallback(p.basename(processedImagePath));
      //     }));
      compute(_processPickedImage, [pickedFile.path, processedImagePath])
          .then((fileName) => processingCompleteCallback(fileName));
      return '';
    }

    final image = img.decodeImage(await picked.readAsBytes())!;
    final resizedImage =
        img.copyResizeCropSquare(image, _shorterSideResizedLength);

    await processedImage.writeAsBytes(img.encodePng(resizedImage));

    picked.delete();

    return p.basename(processedImagePath);
  }

  return null;
}

final _shorterSideResizedLength = 1000;

String _processPickedImage(List<String> fileNames) {
  final input = File(fileNames[0]);
  final bytes = input.readAsBytesSync();
  final image = img.decodeImage(bytes);
  if (image == null) {
    throw 'Unable to read Image'; // TODO: error handling
  }
  final resizedImage =
      img.copyResizeCropSquare(image, _shorterSideResizedLength);
  final png = img.encodePng(resizedImage);
  final output = File(fileNames[1]);
  output.writeAsBytesSync(png);
  input.delete();
  return p.basename(output.path);
}

class ImagesSlide extends Slide {
  final Directory documentsDirectory;

  ImagesSlide(
      {required int id,
      required int briefingId,
      required String name,
      required this.documentsDirectory})
      : super(
            id: id, briefingId: briefingId, type: SlideType.Images, name: name);

  List<ImageWithDescription> get images {
    if (!(data?.hasTable == true)) {
      return [];
    }
    return data!.tableRows!
        .map((row) => ImageWithDescription(
            (row.content?.isNotEmpty == true)
                ? File(_fullFilePath(row.content))
                : null,
            row.header))
        .toList();
  }

  ImageWithDescription addImage(
      {required String image, required String description}) {
    data!.addTableRow(description, image);
    final imgFile = (image.isNotEmpty) ? File(_fullFilePath(image)) : null;
    return ImageWithDescription(imgFile, description);
  }

  void moveImage({required int from, required int to}) {
    data!.moveTableRow(from: from, to: to);
  }

  final _pendingDeletes = <String>[];

  void removeImageAt(int index) {
    _pendingDeletes.add(_fullFilePath(data!.tableRows![index].content));
    data!.deleteTableRow(index);
  }

  @override
  Future<void> commit() async {
    await performFileDeletes();
  }

  Future<void> performFileDeletes() async {
    for (final filename in _pendingDeletes) {
      final file = File(filename);
      if (await file.exists()) {
        await file.delete().then(
              (value) => debugPrint('$file deleted.'),
              onError: (err) => print('could not delete $file, because $err'),
            );
      }
    }
  }

  void setDescriptionAt(int position, String description) {
    data!.tableRows![position].header = description;
  }

// TODO rethink cleanup of image files after editing moodboard, especially:
// - when to delete removed images
// - when to delete replaced images
// - when to delete added images after discard
// - how to handle not yet deleted images in case of app crash / termination

  void setImageAt(int position, String? image) {
    final oldFilename = data!.tableRows![position].content;
    if (oldFilename != null) {
      _pendingDeletes.add(oldFilename);
      // final oldFile = File(_fullFilePath(oldFilename));
      // oldFile.exists().then((exists) {
      //   if (exists) {
      //     oldFile.delete().then(
      //           (value) => print('File $oldFile deleted.'),
      //           onError: (err) =>
      //               print('couldn\'t delete $oldFile, because $err'),
      //         );
      //   }
      // });
    }
    data!.tableRows![position].content = image;
  }

  String _fullFilePath(String? filename) =>
      p.join(documentsDirectory.path, briefingId.toString(), filename);
}

class ImageWithDescription {
  final File? imageFile;
  final String? description;

  ImageWithDescription(this.imageFile, this.description);

  @override
  String toString() => 'ImageWithDescription($imageFile, $description)';
}
