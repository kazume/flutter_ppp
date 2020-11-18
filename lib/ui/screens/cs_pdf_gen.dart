import 'dart:io';
import 'dart:ui' as dart_ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

import '../../data/model/slide.dart';
import '../../data/repository.dart';
import '../slides/chart_slide_widget.dart';
import '../slides/donut_slide_widget.dart';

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
    dart_ui.Image image = await boundary.toImage(pixelRatio: 3.0);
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

    page.graphics.drawImage(
      await _bitmapForPaintAtIndex(0),
      Rect.fromLTWH(0, 0, 300, 300),
    );

    page.graphics.drawImage(
      await _bitmapForPaintAtIndex(1),
      Rect.fromLTWH(0, 400, 300, 300),
    );

    var byteData = document.save();
    document.dispose();

    final dir = await getApplicationDocumentsDirectory();
    String path = dir.path;
    File file = File('$path/testOutput.pdf');
    await file.writeAsBytes(byteData);

    OpenFile.open(file.path);
  }

  List<GlobalKey> _slidesPaintKeysList = [];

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
