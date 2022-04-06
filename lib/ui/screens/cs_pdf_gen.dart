import 'dart:io';
import 'dart:ui' as dart_ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/chart_slide.dart';
import 'package:ppp/data/model/slides/donut_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/slides/chart_slide_widget.dart';
import 'package:ppp/ui/slides/donut_slide_widget.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class CsPdfGen extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
        body: PdfGenBody(),
      );
}

class PdfGenBody extends StatelessWidget {
  Widget _buildTopLayer(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //CircularProgressIndicator(), // cannot use, will stutter :(
            Text('please wait...'),
          ],
        ),
      ],
    );
  }

  Future<PdfBitmap?> _bitmapForPaintAtIndex(int index,
      [int startMillis = 0]) async {
    final key = _slidesPaintKeysList[index];

    //print(
    //  '${DateTime.now().millisecondsSinceEpoch - startMillis} ms \t requesting image for Index $index',
    //);
    RenderRepaintBoundary boundary =
        key.currentContext!.findRenderObject() as RenderRepaintBoundary;
    dart_ui.Image image = await boundary.toImage(pixelRatio: 2.0);
    final bytes = await image.toByteData(format: dart_ui.ImageByteFormat.png);
    if (bytes == null) {
      return null;
    }

    final imageBytes =
        bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes);

    //print(
    //  '${DateTime.now().millisecondsSinceEpoch - startMillis} ms \t now, just put it into an object',
    //);

    final theBitmap = PdfBitmap(imageBytes);
    //print(
    //  '${DateTime.now().millisecondsSinceEpoch - startMillis} ms \t returning it.',
    //);
    return theBitmap;
  }

  Future<void> _generateAndOpenPdf(BuildContext context) async {
    //print('generate and open PDF');
    final startMillis = DateTime.now().millisecondsSinceEpoch;

    var document = PdfDocument();
    document.pageSettings.size = PdfPageSize.a4;
    document.pageSettings.orientation = PdfPageOrientation.landscape;
    document.pageSettings.margins.all = 10;
    var page = document.pages.add();

    final pageSize = page.graphics.size;
    final clientSize = page.graphics.clientSize;
    //print('pageSize = $pageSize, clientSize = $clientSize');

    PdfPen pen = PdfPens.coral;

    //print(
    //  '${DateTime.now().millisecondsSinceEpoch - startMillis} ms \t setup complete.',
    //);
    final image1 = await _bitmapForPaintAtIndex(0, startMillis);
    //print(
    //  '${DateTime.now().millisecondsSinceEpoch - startMillis} ms \t got image1',
    //);
    final image2 = await _bitmapForPaintAtIndex(1, startMillis);
    //print(
    //  '${DateTime.now().millisecondsSinceEpoch - startMillis} ms \t got image2',
    //);

    //print('${image1.physicalDimension}');

    if (image1 != null) {
      page.graphics.drawImage(
        image1,
        Rect.fromLTWH(0, 0, 300, image1.height / image1.width * 300),
      );
    }

    page.graphics.drawRectangle(
      bounds: Rect.fromLTWH(0, 0, 575, 822),
      pen: pen,
    );

    if (image1 != null && image2 != null) {
      page.graphics.drawImage(
        image2,
        Rect.fromLTWH(0, image1.height / image1.width * 300 + 20,
            300 * image2.width / image2.height, 300),
      );
    }

    final fontByteData =
        await rootBundle.load('assets/google_fonts/Roboto-Thin.ttf');

    final fontBytes = fontByteData.buffer.asUint8List();

    final myFont = PdfTrueTypeFont(fontBytes, 32);
    // final standardFont = PdfStandardFont(PdfFontFamily.helvetica, 24);

    final message = 'What\'s up, dude?';

    final messageSize = myFont.measureString(message);

    page.graphics.drawString(
      message,
      myFont,
      bounds: Rect.fromLTWH(320, 40, messageSize.width, messageSize.height),
    );

    var byteData = document.save();
    document.dispose();

    final dir = await getApplicationDocumentsDirectory();
    String path = dir.path;
    File file = File('$path/testOutput.pdf');
    await file.writeAsBytes(byteData);

    final filename = file.path;
    //print(
    //  '${DateTime.now().millisecondsSinceEpoch - startMillis} ms \t the PDF is at $filename',
    //);
    await OpenFile.open(filename);
    Navigator.pop(context);
  }

  final List<GlobalKey> _slidesPaintKeysList = [];

  Widget _buildBelowLayers(BuildContext context, Repository repo) {
    final chartSlides = repo
        .allBriefings()
        .then((briefings) => briefings.first)
        .then((briefing) => repo.getAllSlidesForBriefing(briefing.id))
        .then((slidesList) => slidesList
            .where((slide) =>
                (slide.type == SlideType.Chart) ||
                (slide.type == SlideType.Donut))
            .toList());

    return FutureBuilder<List<Slide>>(
      future: chartSlides,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final slides = snapshot.data!;

          WidgetsBinding.instance!
              .addPostFrameCallback((Duration timeStamp) async {
            // print('futureBuilder rendered in $timeStamp');
            await _generateAndOpenPdf(context);
          });

          return Stack(
            children: slides.map((slide) {
              if (slide.type == SlideType.Chart) {
                final key = GlobalKey();
                _slidesPaintKeysList.add(key);
                return RepaintBoundary(
                  key: key,
                  child: Container(
                    padding: const EdgeInsets.all(1.0),
                    color: Colors.black,
                    child: Container(
                      color: Colors.white,
                      child: ChartSlideWidget(slide as ChartSlide),
                    ),
                  ),
                );
              }
              if (slide.type == SlideType.Donut) {
                final key = GlobalKey();
                _slidesPaintKeysList.add(key);
                return RepaintBoundary(
                  key: key,
                  child: DonutSlideWidget(slide as DonutSlide),
                );
              }
              return Text(slide.name);
            }).toList(),
          );
        }
        return Center(child: Text('just a moment...'));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    Repository repo = Provider.of(context, listen: false);

    // WidgetsBinding.instance.addPostFrameCallback((Duration timeStamp) {
    //   print('frame rendered in $timeStamp');
    // });

    return Stack(
      children: [
        _buildBelowLayers(context, repo),
        Container(color: Colors.orange.withOpacity(1.0)),
        _buildTopLayer(context),
      ],
    );
  }
}
