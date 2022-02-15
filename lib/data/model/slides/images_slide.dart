import 'dart:io';

import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:uuid/uuid.dart';

bool _useSourceImageDirectly = false;
// TODO: cleanup@CS
Future<String?> getNameOfPickedAndProcessedImageFor(ImagesSlide slide) async {
  final imagePicker = ImagePicker();
  final pickedFile = await imagePicker.pickImage(
    source: ImageSource.gallery,
    //maxHeight: 200, // crashes?
  );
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
    final processedImagePath = p.join(briefingDirectoryName, '$uuid.png');

    if (_useSourceImageDirectly) {
      await picked.copy(processedImagePath);
    } else {
      final image = img.decodeImage(await picked.readAsBytes())!;
      //print('file read  ${Timeline.now - start} ms');
      //start = Timeline.now;


      final shorterSideResizedLength = 1000; // TODO define
//       final resizedImage = (image.width > image.height)
//           ? img.copyResize(
//               image,
//               height: shorterSideResizedLength,
// //              interpolation: img.Interpolation.nearest,
//             )
//           : img.copyResize(
//               image,
//               width: shorterSideResizedLength,
// //              interpolation: img.Interpolation.average,
//             );
      final resizedImage = img.copyResizeCropSquare(image, 1000);
      print('${resizedImage.width}x${resizedImage.width}');

      //print('resized    ${Timeline.now - start} ms');
      //start = Timeline.now;

      final processedImage = File(processedImagePath);
      await processedImage.writeAsBytes(img.encodePng(resizedImage));

      //print('written    ${Timeline.now - start} ms');
      //start = Timeline.now;
    }
    picked.delete();

    return p.basename(processedImagePath);
  }

  return null;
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
            (row.content != null) ? File(_fullFilePath(row.content)) : null,
            row.header))
        .toList();
  }

  ImageWithDescription addImage(
      {required String image, required String description}) {
    data!.addTableRow(description, image);
    return ImageWithDescription(File(_fullFilePath(image)), description);
  }

  void moveImage({required int from, required int to}) {
    data!.moveTableRow(from: from, to: to);
  }

  void removeImageAt(int index) {
    final file = File(_fullFilePath(data!.tableRows![index].content));
    data!.deleteTableRow(index);
    file.delete().then(
          (value) => print('$file deleted.'),
          onError: (err) => print('couldn\'t delete $file, because $err'),
        );
  }

  void setDescriptionAt(int position, String description) {
    data!.tableRows![position].header = description;
  }

  void setImageAt(int position, String? image) {
    final oldFilename = data!.tableRows![position].content;
    if (oldFilename != null) {
      final oldFile = File(_fullFilePath(oldFilename));
      oldFile.delete().then(
            (value) => print('File $oldFile deleted.'),
            onError: (err) => print('couldn\'t delete $oldFile, because $err'),
          );
    }
    data!.tableRows![position].content = image;
  }

  _fullFilePath(String? filename) =>
      p.join(documentsDirectory.path, briefingId.toString(), filename);
}

class ImageWithDescription {
  final File? imageFile;
  final String? description;

  ImageWithDescription(this.imageFile, this.description);

  @override
  String toString() => 'ImageWithDescription($imageFile, $description)';
}
