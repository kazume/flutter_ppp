import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_archive/flutter_archive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:ppp/data/repository.dart';

class DataFile {
  static Future<File> generate({
    @required Repository repository,
    @required int briefingId,
  }) async {
    final briefing = await repository.getBriefing(briefingId);
    final allSlides = await repository.getAllSlidesForBriefing(briefingId);
    final json = jsonEncode(allSlides);

    final documentsDir = await getApplicationDocumentsDirectory();
    final briefingDir = Directory('${documentsDir.path}/$briefingId');
    final slidesFile = File('${briefingDir.path}/slides.json');
    if (!(await slidesFile.exists())) {
      await slidesFile.create(recursive: true);
    }
    await slidesFile.writeAsString(json);

    final tempDir = await getTemporaryDirectory();
    final zipFile = File('${tempDir.path}/${briefing.name}.ppp');

    if (await zipFile.exists()) {
      await zipFile.delete();
    }
    try {
      await ZipFile.createFromDirectory(
          sourceDir: briefingDir, zipFile: zipFile);
      return zipFile;
    } catch (e) {
      print(e);
    }

    return null;
  }
}
