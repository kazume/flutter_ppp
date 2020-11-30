import 'dart:io';
import 'dart:ui' as dart_ui;

import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/table_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class PdfGenerator {
  final PdfDocument document;

  PdfGenerator() : document = PdfDocument() {
    document.pageSettings.size = PdfPageSize.a4;
    document.pageSettings.orientation = PdfPageOrientation.landscape;
  }

  // _addTestPage() {
  //   final graphics = document.pages.add().graphics;
  //   final font = PdfStandardFont(PdfFontFamily.courier, 20);
  //   final message = 'Hello World';
  //   final messageSize = font.measureString(message);
  //
  //   graphics.drawString(
  //     message,
  //     font,
  //     bounds:
  //         Rect.fromLTWH(0, 0, messageSize.width + 2, messageSize.height + 2),
  //   );
  //
  //   graphics.rotateTransform(90);
  //   graphics.drawString(
  //     'Wello Horld',
  //     font,
  //     bounds: Rect.fromLTWH(
  //       0,
  //       -messageSize.height,
  //       messageSize.width + 2,
  //       messageSize.height + 2,
  //     ),
  //   );
  //
  //   graphics.rotateTransform(-90.0 - 90);
  //   graphics.drawString(
  //     'Hollo Werld',
  //     font,
  //     bounds: Rect.fromLTWH(
  //       -graphics.clientSize.height,
  //       0,
  //       messageSize.width + 0,
  //       messageSize.height + 0,
  //     ),
  //   );
  // }

  // _addDemoPage() {
  //   final page = document.pages.add();
  //   final graphics = page.graphics;
  //
  //   //Loads the image from base64 string
  //   PdfImage image = PdfBitmap.fromBase64String(
  //       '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');
  //
  //   //Draws the image to the PDF page
  //   page.graphics.drawImage(
  //       image,
  //       Rect.fromLTWH(
  //         (page.getClientSize().width - image.width) / 2,
  //         0,
  //         image.width.toDouble(),
  //         image.height.toDouble(),
  //       ));
  //
  //   PdfBrush solidBrush = PdfSolidBrush(PdfColor(126, 151, 173));
  //   Rect bounds =
  //       Rect.fromLTWH(0, image.height + 10.0, graphics.clientSize.width, 30);
  //
  //   //Draws a rectangle to place the heading in that region
  //   graphics.drawRectangle(brush: solidBrush, bounds: bounds);
  // }

  save(String filename) {
    //while (document.pages.count < 14) {
    //  document.pages.add();
    //}

    File(filename).writeAsBytesSync(document.save());
  }

  Future<void> printBriefing({
    int id,
    Repository repository,
    List<GlobalKey> renderKeys,
  }) async {
    final briefing = await repository.getBriefing(id);
    final slides = await repository.getAllSlidesForBriefing(id);

    final robotoThinByteData =
        await rootBundle.load('assets/google_fonts/Roboto-Thin.ttf');

    final robotoThinBytes = robotoThinByteData.buffer.asUint8List();

    final oswaldMediumBytes =
        (await rootBundle.load('assets/google_fonts/Oswald-Medium.ttf'))
            .buffer
            .asUint8List();

    final robotoRegularBytes =
        (await rootBundle.load('assets/google_fonts/Roboto-Regular.ttf'))
            .buffer
            .asUint8List();

    final robotoBoldBytes =
        (await rootBundle.load('assets/google_fonts/Roboto-Bold.ttf'))
            .buffer
            .asUint8List();

    final oswaldLightBytes =
        (await rootBundle.load('assets/google_fonts/Oswald-Light.ttf'))
            .buffer
            .asUint8List();

    final robotoThin24 = PdfTrueTypeFont(robotoThinBytes, 24);
    final robotoRegular10 = PdfTrueTypeFont(robotoRegularBytes, 10);
    final robotoRegular105 = PdfTrueTypeFont(robotoRegularBytes, 10.5);
    final robotoBold12 = PdfTrueTypeFont(robotoBoldBytes, 12);
    final oswaldMedium18 = PdfTrueTypeFont(oswaldMediumBytes, 18);
    final oswaldMedium14 = PdfTrueTypeFont(oswaldMediumBytes, 14);
    final briefingNameFont = oswaldMedium18;
    final oswaldLight15 = PdfTrueTypeFont(oswaldLightBytes, 15);
    final oswaldLight20 = PdfTrueTypeFont(oswaldLightBytes, 20);
    //final standardFont = PdfStandardFont(PdfFontFamily.helvetica, 12);

    final briefingName = '${briefing.name.toUpperCase()}';
    final briefingMeasure = robotoThin24.measureString(briefingName);

    // layout setup
    final double leftStart = 42;

    final double briefingNamePositionTop = 7;
    final double pageCounterPositionTop = 36;

    final double linePositionTop = 66;
    final double lineWidth = 396;

    final double slideNamePositionTop = 81;

    final double contentPositionTop = 127;

    for (int i = 0; i < slides.length; i += 1) {
      final slide = slides[i];
      final page = document.pages.add();
      final graphics = page.graphics;
      // print('slide named ${slide.name}, renderKey = ${renderKeys[i]}');

      // draw slide 'scaffold'

      graphics.drawString(
        briefingName,
        briefingNameFont,
        bounds: Rect.fromLTWH(
          leftStart,
          briefingNamePositionTop,
          briefingMeasure.width,
          briefingMeasure.height,
        ),
      );

      final pageCounter = '${i + 1} / ${slides.length} PAGES';
      final pageCounterMeasure = oswaldLight15.measureString(pageCounter);
      // print('h = ${graphics.clientSize.height}');
      page.graphics.drawString(
        pageCounter,
        oswaldLight15,
        bounds: Rect.fromLTWH(
          leftStart,
          pageCounterPositionTop,
          pageCounterMeasure.width,
          pageCounterMeasure.height,
        ),
      );

      graphics.drawLine(
        PdfPen(PdfColor(30, 30, 30), width: 0.3),
        Offset(leftStart, linePositionTop),
        Offset(leftStart + lineWidth, linePositionTop),
      );

      final slideName = slide.name.toUpperCase();
      final slideNameMeasure = oswaldLight20.measureString(slideName);

      graphics.drawString(
        slideName,
        oswaldLight15,
        bounds: Rect.fromLTWH(
          leftStart,
          slideNamePositionTop,
          slideNameMeasure.width,
          slideNameMeasure.height,
        ),
      );

      // and now the content

      if (slide.type == SlideType.Text) {
        PdfTextElement(
          text: slide.content,
          font: robotoRegular10,
          format: PdfStringFormat(
            lineSpacing: 6.2,
            //alignment: PdfTextAlignment.justify,
          ),
        ).draw(
          page: page,
          bounds: Rect.fromLTWH(
            leftStart,
            contentPositionTop,
            page.graphics.clientSize.width / 2,
            page.graphics.clientSize.height - contentPositionTop,
          ),
        );
      } else if (slide.content?.isNotEmpty == true) {
        final double notesAndCommentsLeft = 495;

        page.graphics.drawString(
          'NOTES & COMMENTS',
          oswaldMedium14,
          bounds: Rect.fromLTWH(
            notesAndCommentsLeft,
            130,
            200,
            50,
          ),
        );

        PdfTextElement(
          text: slide.content,
          font: robotoRegular105,
          format: PdfStringFormat(
            lineSpacing: 2.5,
          ),
        ).draw(
          page: page,
          bounds: Rect.fromLTWH(
            notesAndCommentsLeft,
            166,
            250,
            350,
          ),
        );
      }
      if (slide.type == SlideType.Timeline) {
        final double leftTimelineLine1 = 136;

        final linePen = PdfPen(
          PdfColor(180, 180, 180),
          width: 0.6,
          //dashStyle: PdfDashStyle.dashDotDot,
          //dashStyle: PdfDashStyle.custom,
        );
        linePen.dashPattern = [10.0, 4.0];

        graphics.drawLine(
          linePen,
          Offset(leftTimelineLine1, contentPositionTop),
          Offset(leftTimelineLine1, page.graphics.clientSize.height - 20),
        );
      }

      if (slide.type == SlideType.Chart ||
          slide.type == SlideType.Donut ||
          slide.type == SlideType.Funnel) {
        final double maxWidth = 380;
        final double maxHeight =
            page.graphics.clientSize.height - contentPositionTop;
        final maxRatio = maxWidth / maxHeight;

        RenderRepaintBoundary boundary =
            renderKeys[i].currentContext?.findRenderObject();

        dart_ui.Image image = await boundary.toImage(pixelRatio: 2.0);
        final imageBytes =
            (await image.toByteData(format: dart_ui.ImageByteFormat.png))
                .buffer
                .asUint8List();
        final pdfBitmap = PdfBitmap(imageBytes);
        final pdfBitmapRatio = pdfBitmap.width / pdfBitmap.height;

        final fitWidth =
            (pdfBitmapRatio > maxRatio) ? maxWidth : pdfBitmapRatio * maxHeight;
        final fitHeight =
            (pdfBitmapRatio > maxRatio) ? maxWidth / pdfBitmapRatio : maxHeight;

        page.graphics.drawImage(
            pdfBitmap,
            Rect.fromLTWH(
              leftStart,
              contentPositionTop,
              fitWidth,
              fitHeight,
            ));

        // final bluePen = PdfPens.blue;
        // final redPen = PdfPens.red;
        // page.graphics.drawRectangle(
        //     pen: bluePen,
        //     bounds: Rect.fromLTWH(
        //       leftStart,
        //       contentPositionTop,
        //       fitWidth,
        //       fitHeight,
        //     ));
        // page.graphics.drawRectangle(
        //     pen: redPen,
        //     bounds: Rect.fromLTWH(
        //       leftStart,
        //       contentPositionTop,
        //       maxWidth,
        //       maxHeight,
        //     ));
      }

      if (slide.type == SlideType.Table) {
        var columnOffsetFactor = 0;
        final columnOffsetValue = 376;

        final contentFont = robotoRegular10;
        final headerFont = robotoBold12;

        final double leftLine1 = 136;
        final double maxContentHeight = 321;

        final linePen = PdfPen(
          PdfColor(150, 150, 150),
          width: 0.6,
          //dashStyle: PdfDashStyle.dashDotDot,
          //dashStyle: PdfDashStyle.custom,
        );

        final tableSlide = slide as TableSlide;
        final double textMargin = 11.2;
        final double tableTextLeft1 = 160;
        final double tableContentMaxWidth = 220;
        final double lineSpace = 4.5;
        var currentPos = contentPositionTop;
        var firstInColumn = true;

        final lastRow = tableSlide.tableRows?.last;

        for (final row in tableSlide.tableRows) {
          final measureContent = contentFont.measureString(row.content);
          final measureHeader = headerFont.measureString(row.header);
          final numRows = (measureContent.width / tableContentMaxWidth).ceil();
          final textBoxHeight =
              numRows * (measureContent.height) + (numRows) * lineSpace + 1;

          if (currentPos + textBoxHeight >
              contentPositionTop + maxContentHeight) {
            linePen.dashPattern = [11.0, 4.0];

            graphics.drawLine(
              linePen,
              Offset((columnOffsetValue * columnOffsetFactor) + leftLine1,
                  contentPositionTop),
              Offset((columnOffsetValue * columnOffsetFactor) + leftLine1,
                  currentPos - textMargin),
            );

            if (columnOffsetFactor < 1) {
              columnOffsetFactor = 1;
              currentPos = contentPositionTop;
              firstInColumn = true;
            } else
              break;
          }

          if (firstInColumn) {
            firstInColumn = false;
          } else {
            linePen.dashPattern = [11.0, 4.0];
            graphics.drawLine(
              linePen,
              Offset((columnOffsetValue * columnOffsetFactor) + leftStart,
                  currentPos),
              Offset(
                  (columnOffsetValue * columnOffsetFactor) +
                      tableTextLeft1 +
                      tableContentMaxWidth,
                  currentPos),
            );
          }

          graphics.drawString(
            row.header,
            headerFont,
            bounds: Rect.fromLTWH(
              (columnOffsetValue * columnOffsetFactor) + leftStart,
              currentPos +
                  textMargin +
                  (textBoxHeight - measureHeader.height) / 2,
              measureHeader.width + 1,
              measureHeader.height + 1,
            ),
          );

          PdfTextElement(
            text: row.content,
            font: contentFont,
            format: PdfStringFormat(lineSpacing: lineSpace),
          ).draw(
            page: page,
            bounds: Rect.fromLTWH(
              (columnOffsetValue * columnOffsetFactor) + tableTextLeft1,
              currentPos + textMargin,
              tableContentMaxWidth,
              textBoxHeight,
            ),
          );

          currentPos = currentPos + textBoxHeight + 2 * textMargin;

          if (row == lastRow) {
            linePen.dashPattern = [11.0, 4.0];
            graphics.drawLine(
              linePen,
              Offset((columnOffsetValue * columnOffsetFactor) + leftLine1,
                  contentPositionTop),
              Offset((columnOffsetValue * columnOffsetFactor) + leftLine1,
                  currentPos - textMargin),
            );
          }
        }
      }

      if (slide.type != SlideType.Text &&
          slide.type != SlideType.Table &&
          slide.type != SlideType.Chart &&
          slide.type != SlideType.Donut &&
          slide.type != SlideType.Funnel) {
        page.graphics.rotateTransform(-45);

        page.graphics.drawString(
          'NOT YET IMPLEMENTED',
          oswaldLight20,
          pen: PdfPens.khaki,
          bounds: Rect.fromLTWH(-50, 360, 400, 400),
        );

        page.graphics.rotateTransform(45);
      }

      // final lineBrush = PdfSolidBrush(ColorPalette.accentColor.toPdfColor());
      //
      // final leftRect = Rect.fromLTWH(
      //     briefingMeasure.height + 1, 0, 3, page.graphics.clientSize.height);
      //
      // page.graphics.drawRectangle(brush: lineBrush, bounds: leftRect);
      //
      // final state = page.graphics.save();
      // //page.graphics.rotateTransform(-40);
      //
      // page.graphics.rotateTransform(-90);
      //
      // page.graphics.drawString(
      //   briefingName,
      //   font,
      //   bounds: bounds,
      // );

      // final graphics = page.graphics;
      // final messageSize = font.measureString(theString);
      // graphics.drawString(
      //   'Hollo Werld',
      //   font,
      //   bounds: Rect.fromLTWH(
      //     -graphics.clientSize.height,
      //     0,
      //     messageSize.width + 0,
      //     messageSize.height + 0,
      //   ),
      // );

      // //page.graphics.rotateTransform(0.0);
      //
      // page.graphics.drawString(
      //   'TEST-TEST-TEST',
      //   font,
      //   bounds: Rect.fromLTWH(
      //     -200,
      //     -20,
      //     200,
      //     200,
      //   ),
      // );
      //
      // page.graphics.drawRectangle(
      //   pen: PdfPens.blue,
      //   bounds: bounds,
      // );
      //
      // page.graphics.drawRectangle(
      //   pen: PdfPens.green,
      //   bounds: Rect.fromLTWH(
      //       0, 0, page.getClientSize().width, page.getClientSize().height),
      // );

      // page.graphics.setTransparency(0.15);
      //
      // page.graphics.rotateTransform(-35);
      //
      // page.graphics.drawString('Imported using ASSential_PDF',
      //     PdfStandardFont(PdfFontFamily.helvetica, 20),
      //     pen: PdfPens.red,
      //     brush: PdfBrushes.red,
      //     bounds: Rect.fromLTWH(-150, 450, 0, 0));

      // page.graphics.restore(state);

      //if (count == 4) break;
    }
  }
}

extension ColorTranslation on Color {
  PdfColor toPdfColor() =>
      PdfColor(this.red, this.green, this.blue, this.alpha);
}
