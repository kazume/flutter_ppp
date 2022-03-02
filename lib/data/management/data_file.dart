import 'dart:convert';
import 'dart:io';

import 'package:flutter_archive/flutter_archive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p show basename;
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/data/repository.dart';

class DataFile {
  static Future<File?> generate({
    required Repository repository,
    required int briefingId,
  }) async {
    final briefing = await (repository.getBriefing(briefingId));

    if (briefing == null) {
      return null;
    }

    final allSlides = await repository.getAllSlidesForBriefing(briefingId);
    briefing.numberOfSlides = allSlides.length;
    final jsonBriefing = jsonEncode(briefing);
    // print('jsonBriefing = $jsonBriefing');
    final jsonSlides = jsonEncode(allSlides);
    // print('jsonSlides = $jsonSlides');

    final documentsDir = await getApplicationDocumentsDirectory();

    // we assume all images and other assets are in this directory!
    final briefingDir = Directory('${documentsDir.path}/$briefingId');

    final briefingFile = File('${briefingDir.path}/b.json');
    if (!(await briefingFile.exists())) {
      await briefingFile.create(recursive: true);
    }
    await briefingFile.writeAsString(jsonBriefing);

    final slidesFile = File('${briefingDir.path}/s.json');
    if (!(await slidesFile.exists())) {
      await slidesFile.create(recursive: true);
    }
    await slidesFile.writeAsString(jsonSlides);

    final tempDir = await getTemporaryDirectory();
    final zipFile = File('${tempDir.path}/${briefing.name}.ppp');

    if (await zipFile.exists()) {
      await zipFile.delete();
    }

    final includedFiles = ['b.json', 's.json'];
    for (final slide in allSlides) {
      if (slide is ImagesSlide) {
        for (final image in slide.images) {
          if (image.imageFile != null) {
            includedFiles.add(p.basename(image.imageFile!.path));
          }
        }
      }
    }

    try {
      await ZipFile.createFromDirectory(
          sourceDir: briefingDir,
          zipFile: zipFile,
          onZipping: (filePath, isDirectory, _) {
            final include = includedFiles.contains(p.basename(filePath));
            //print('ZIP ${include ? '++' : '--'} $filePath');
            return include
                ? ZipFileOperation.includeItem
                : ZipFileOperation.skipItem;
          });
      return zipFile;
    } catch (e) {
      print(e);
    }

    return null;
  }
}
