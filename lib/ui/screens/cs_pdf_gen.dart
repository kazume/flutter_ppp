import 'dart:io';
import 'dart:ui' as dart_ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/slides/chart_slide_widget.dart';
import 'package:ppp/ui/slides/donut_slide_widget.dart';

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
            IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            SizedBox(width: 20),
            FlatButton(
              color: Colors.yellow,
              onPressed: _generateAndOpenPdf,
              child: Text('open...'),
            ),
          ],
        ),
      ],
    );
  }

  Future<PdfBitmap> _bitmapForPaintAtIndex(int index) async {
    final key = _slidesPaintKeysList[index];

    RenderRepaintBoundary boundary = key.currentContext.findRenderObject();
    dart_ui.Image image = await boundary.toImage(pixelRatio: 5.0);
    final bytes = await image.toByteData(format: dart_ui.ImageByteFormat.png);
    final imageBytes =
        bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes);

    return PdfBitmap(imageBytes);
  }

  void _generateAndOpenPdf() async {
    print('generate and open PDF');

    var document = PdfDocument();
    document.pageSettings.size = PdfPageSize.a4;
    var page = document.pages.add();

    final image1 = await _bitmapForPaintAtIndex(0);

    print('${image1.physicalDimension}');

    page.graphics.drawImage(
      image1,
      Rect.fromLTWH(0, 0, 300, image1.height / image1.width * 300),
    );

    final image2 = await _bitmapForPaintAtIndex(1);

    page.graphics.drawImage(
      image2,
      Rect.fromLTWH(0, image1.height / image1.width * 300 + 20,
          300 * image2.width / image2.height, 300),
    );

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

    OpenFile.open(file.path);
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
          final slides = snapshot.data;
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
                        child: ChartSlideWidget(slide),
                      )),
                );
              }
              if (slide.type == SlideType.Donut) {
                final key = GlobalKey();
                _slidesPaintKeysList.add(key);
                return RepaintBoundary(
                  key: key,
                  child: DonutSlideWidget(slide),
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

    return Stack(
      children: [
        _buildBelowLayers(context, repo),
        Container(color: Colors.orange.withOpacity(1.0)),
        _buildTopLayer(context),
      ],
    );
  }
}
