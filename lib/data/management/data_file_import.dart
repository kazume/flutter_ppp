import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_archive/flutter_archive.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:rxdart/rxdart.dart';

enum DataFileImportStatus {
  extractingInfo,
  infoAvailable,
  importingAndCleanup,
  idle,
  error,
}

class DataFileImportEvent {
  final DataFileImportStatus status;
  final Briefing? briefing;
  final String? errorMessage;

  DataFileImportEvent(this.status, [this.briefing, this.errorMessage]);

  const DataFileImportEvent.extracting()
      : status = DataFileImportStatus.extractingInfo,
        briefing = null,
        errorMessage = null;
  const DataFileImportEvent.infoAvailable(Briefing b)
      : status = DataFileImportStatus.infoAvailable,
        briefing = b,
        errorMessage = null;
  const DataFileImportEvent.importing()
      : status = DataFileImportStatus.importingAndCleanup,
        briefing = null,
        errorMessage = null;
  const DataFileImportEvent.idle()
      : status = DataFileImportStatus.idle,
        briefing = null,
        errorMessage = null;
  const DataFileImportEvent.error(String message)
      : status = DataFileImportStatus.error,
        briefing = null,
        errorMessage = message;
}

class DataFileImportBloc {
  DataFileImportBloc._();
  static DataFileImportBloc? _instance;
  factory DataFileImportBloc() {
    _instance ??= DataFileImportBloc._();
    return _instance!;
  }

  final _intentReceived = BehaviorSubject.seeded(false);
  ValueStream<bool> get intentReceived => _intentReceived.stream;

  final _importStatus =
      BehaviorSubject<DataFileImportEvent>.seeded(DataFileImportEvent.idle());
  ValueStream<DataFileImportEvent> get importStatus => _importStatus.stream;

  Directory? _temporaryDirectory;
  Briefing? briefing;
  List<Slide>? _slides;

  Future<void> processIncoming(String url, {BuildContext? context}) async {
    if (_importStatus.value.status == DataFileImportStatus.idle) {
      _intentReceived.add(true);
    }
    _importStatus.add(DataFileImportEvent.extracting());
    briefing = null;

    //print('received URL: "$url"');

    Uri zipFileUri;
    try {
      zipFileUri = Uri.parse(url);
    } on FormatException catch (e) {
      // print(e);
      //message = 'could not access file ${e.message}';
      _importStatus.add(DataFileImportEvent.error(e.message));
      return;
    }
    //await Future.delayed(Duration(milliseconds: 1200));

    if (_temporaryDirectory == null) {
      final tempDir = await getTemporaryDirectory();
      _temporaryDirectory =
          Directory(tempDir.absolute.path + '/' + 'unzip_incoming');
    }

    if (await _temporaryDirectory!.exists()) {
      await _temporaryDirectory!.delete(recursive: true);
    }
    await _temporaryDirectory!.create();

    //print('should extract to: $_temporaryDirectory');

    final zipFile = File.fromUri(zipFileUri);
    //print('reading from file: $zipFile');

    try {
      await ZipFile.extractToDirectory(
        zipFile: zipFile,
        destinationDir: _temporaryDirectory!,
        // onExtracting: (zipEntry, progress) {
        //   print('${zipEntry.name} \t $progress');
        //   return ExtractOperation.extract;
        // },
      );
    } on PlatformException catch (e) {
      String errorMessage = e.message ?? e.toString();
      errorMessage = 'Cannot import from ${p.basename(zipFile.path)}';
      _importStatus.add(DataFileImportEvent.error(errorMessage));
      return;
    }

    final briefingJson = File(_temporaryDirectory!.absolute.path + '/b.json');
    final slidesJson = File(_temporaryDirectory!.absolute.path + '/s.json');
    if (await briefingJson.exists() && await slidesJson.exists()) {
      briefing =
          Briefing.fromJson(jsonDecode(await briefingJson.readAsString()));

      Iterable slidesIterable = jsonDecode(await slidesJson.readAsString());
      _slides = slidesIterable.map((e) => Slide.fromJson(e)).toList();
    }

    if (briefing != null) {
      _importStatus.add(DataFileImportEvent.infoAvailable(briefing!));
    } else {
      String briefingLabel = 'briefing';
      if (context != null) {
        briefingLabel = I18n.of(context).briefingWordSingular;
      }

      _importStatus
          .add(DataFileImportEvent.error('Unable to parse $briefingLabel'));
    }
  }

  Future<void> cancel() async => _cleanup();

  Future<void> _cleanup() async {
    _importStatus.add(DataFileImportEvent.importing());
    await _temporaryDirectory?.delete(recursive: true);
    briefing = null;
    _slides = null;
    _intentReceived.add(false);
    _importStatus.add(DataFileImportEvent.idle());
  }

  Future<void> import({required Repository repository}) async {
    _importStatus.add(DataFileImportEvent.importing());

    final newBriefing = await repository.createBriefing(
      briefing!.name,
      creationDate: briefing!.createdAt,
    );

    final documentsDirectory = await getApplicationDocumentsDirectory();
    await Directory(p.join(documentsDirectory.path, newBriefing!.id.toString()))
        .create();

    for (final slide in _slides!) {
      Slide newSlide = await repository.addSlideForBriefing(
          newBriefing.id, slide.type, slide.name, slide.content ?? '');
      newSlide.data = slide.data;
      newSlide.lastEdit = slide.lastEdit;

      if (newSlide.type == SlideType.Images) {
        final imagesSlide = newSlide as ImagesSlide;
        for (final image in imagesSlide.images) {
          //print('should import image "${image.description}"');
          final path = image.imageFile?.path;
          if (path != null) {
            final basename = p.basename(path);

            // TODO: change the randomly generated image ID at import ???
            final file = File(p.join(_temporaryDirectory!.path, basename));
            await file.copy(p.join(
              documentsDirectory.path,
              newBriefing.id.toString(),
              basename,
            ));
          }
          //print('${p.basename(image.imageFile?.path ?? '')}');
        }
      }

      await repository.updateSlide(newSlide);
    }

    await _cleanup();
  }

  // void dispose() {
  //   _importStatus.close();
  //   _intentReceived.close();
  // }
}
