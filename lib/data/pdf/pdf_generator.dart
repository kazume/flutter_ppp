import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as dart_ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/checklist_slide.dart';
import 'package:ppp/data/model/slides/minimum_viable_product_slide.dart';
import 'package:ppp/data/model/slides/personas_slide.dart';
import 'package:ppp/data/model/slides/table_slide.dart';
import 'package:ppp/data/model/slides/timeline_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class PdfGenerator {
  final _decoLineLeft = 1.552;
  final _decoLineTop = 3.845;
  final _decoLineLength = 26.596;
  final _decoLineColor = Color(0xff8A8A8A);

  final _briefingNameTop = 1.587;
  final _slideNameTop = 2.575;
  final _lastEditRight = 1.552;
  final _lastEditTop = 2.963;
  final _textLeft = 3.069;
  final _headersColor = Color(0xff171717);

  final _textColor = Color(0xff2E2B2C);

  final _textTop = 4.974;
  final _colHeight = 12.658;

  final _colWidth = 11.4285;
  final _colSpace = 2.222;

  final PdfDocument document;

  PdfGenerator() : document = PdfDocument() {
    document.pageSettings.size = PdfPageSize.a4;
    document.pageSettings.orientation = PdfPageOrientation.landscape;

    _marginTop = document.pageSettings.margins.top / _fromCm(1);
    _marginLeft = document.pageSettings.margins.left / _fromCm(1);
    _marginRight = document.pageSettings.margins.right / _fromCm(1);
    _marginBottom = document.pageSettings.margins.bottom / _fromCm(1);

    // print(
    //     'margins are (L T R B): $_marginLeft $_marginTop $_marginRight $_marginBottom');
  }

  double _marginTop;
  double _marginLeft;
  double _marginRight;
  double _marginBottom;

  generateTestPage() {
    document.pageSettings.margins.all = 0;
    final page = document.pages.add();
    final defaultFont = PdfStandardFont(PdfFontFamily.courier, 12);

    final graphics = page.graphics;

    // graphics.drawString('Test Page', defaultFont);
    //
    // graphics.drawLine(
    //   PdfPens.blue,
    //   Offset(0, graphics.clientSize.height / 2),
    //   Offset(graphics.clientSize.width, graphics.clientSize.height / 2),
    // );

    graphics.drawString(
      'Top Left',
      defaultFont,
      bounds: Rect.fromLTWH(_fromCm(1), _fromCm(1), 100, 50),
    );
    graphics.drawString(
      'Bottom Right',
      defaultFont,
      bounds: Rect.fromLTWH(graphics.clientSize.width - 100,
          graphics.clientSize.height - 50, 100, 50),
    );

    final linePen = PdfPen(PdfColor(0, 0, 0), width: 1.0);

    for (int i = 0; i < 7; i++) {
      final offsetLineStart = Offset(_fromCm(0.1 * i), _fromCm(3.0 * i));
      final offsetLineEnd = Offset(_fromCm(0.1 * i), _fromCm(3.0 * (i + 1)));

      graphics.drawLine(linePen, offsetLineStart, offsetLineEnd);
    }
  }

  // 595 x 842 <==> 21,0 x 29,7 //
  double _fromCm(double cm) => (cm == null) ? null : cm * (85.0) / 3.0;

  save(String filename) {
    //while (document.pages.count < 14) {
    //  document.pages.add();
    //}

    File(filename).writeAsBytesSync(document.save());
  }

  Map<String, Uint8List> _fontByteCache = {};

  Future<Map<double, PdfTrueTypeFont>> _loadFont(String fontName,
      [String directory]) async {
    final fontsDirectory = directory ?? 'google_fonts';
    final byteData =
        await rootBundle.load('assets/$fontsDirectory/$fontName.ttf');
    final bytes = byteData.buffer.asUint8List();
    _fontByteCache[fontName] = bytes;
    return _fontCache[fontName] = {};
  }

  Map<String, Map<double, PdfTrueTypeFont>> _fontCache = {};

  PdfTrueTypeFont _initFontWithSize(String name, double size) {
    final font = PdfTrueTypeFont(_fontByteCache[name], size);
    _fontCache[name][size] = font;
    return font;
  }

  Future<PdfTrueTypeFont> _getFont(String name, double size,
      {String directory}) async {
    final font = _fontCache[name] ?? await _loadFont(name, directory);
    return font[size] ?? _initFontWithSize(name, size);
  }

  Color _boundBoxColor; // = Colors.lightGreenAccent;

  PdfFont _robotoThin24;
  PdfFont _robotoRegular10;
  PdfFont _robotoRegular103;
  PdfFont _robotoBold12;
  PdfFont _oswaldMedium18;
  PdfFont _oswaldMedium14;
  PdfFont _oswaldMedium21;
  PdfFont _oswaldLight11;
  PdfFont _oswaldLight15;
  PdfFont _oswaldLight20;
  PdfFont _icons36;
  PdfBitmap _checkedBitmap;
  PdfBitmap _uncheckedBitmap;

  Future<void> printBriefing({
    int id,
    Repository repository,
    List<GlobalKey> renderKeys,
  }) async {
    // read briefing data
    final briefing = await repository.getBriefing(id);
    final slides = await repository.getAllSlidesForBriefing(id);

    // setup fonts
    _robotoThin24 = await _getFont('Roboto-Thin', 24);
    _robotoRegular10 = await _getFont('Roboto-Regular', 10);
    _robotoRegular103 = await _getFont('Roboto-Regular', 10.3);
    _robotoBold12 = await _getFont('Roboto-Bold', 12);
    _oswaldMedium21 = await _getFont('Oswald-Medium', 21);
    _oswaldMedium18 = await _getFont('Oswald-Medium', 18);
    _oswaldMedium14 = await _getFont('Oswald-Medium', 14);
    _oswaldLight11 = await _getFont('Oswald-Light', 11);
    _oswaldLight15 = await _getFont('Oswald-Light', 15);
    _oswaldLight20 = await _getFont('Oswald-Light', 20);
    _icons36 = await _getFont('PppIcons', 36, directory: 'icons');

    _checkedBitmap = PdfBitmap(
        (await rootBundle.load('assets/icons/checked.png'))
            .buffer
            .asUint8List());

    _uncheckedBitmap = PdfBitmap(
        (await rootBundle.load('assets/icons/unchecked.png'))
            .buffer
            .asUint8List());

////

    final briefingName = '${briefing.name.toUpperCase()}';
    //final briefingMeasure = robotoThin24.measureString(briefingName);

    // for (final slide in slides) {
    //   final page = document.pages.add();
    //
    // }

    // layout setup
    final double leftStart = 42;

    // final double pageCounterPositionTop = 36;
    //
    // final double linePositionTop = 66;
    // final double lineWidth = 396;
    // be mapped to in a chat window
    // final double slideNamePositionTop = 81;

    final double contentPositionTop = 127;

    for (int i = 0; i < slides.length; i += 1) {
      final slide = slides[i];

      final slideName = slide.name.toUpperCase();
      String lastEdit =
          'LAST EDIT ${slide.lastEdit.day.toString().padLeft(2, '0')}.${slide.lastEdit.month.toString().padLeft(2, '0')}.${slide.lastEdit.year}';

      int pageForSlide = 1;

      PdfPage page = document.pages.add();
      PdfGraphics graphics = page.graphics;

      _printHeader(page, briefingName, slideName, lastEdit, pageForSlide);

      // Slide Content
      switch (slide.type) {
        // single main column basic layout
        case SlideType.Text:
          final spacing = 18.0 -
              _robotoRegular10
                  .measureString(slide.content.substring(0, 3))
                  .height;

          final pdfStringFormat = PdfStringFormat(
            lineSpacing: spacing,
            alignment: PdfTextAlignment.justify,
          );

          String remainingText = slide.content;
          PdfLayoutFormat layoutFormat = PdfLayoutFormat(
            layoutType: PdfLayoutType.onePage,
            breakType: PdfLayoutBreakType.fitColumnsToPage,
          );
          while (remainingText != null && remainingText.isNotEmpty) {
            PdfTextElement textElement = PdfTextElement(
              text: remainingText,
              font: _robotoRegular10,
              brush: PdfSolidBrush(_textColor.toPdfColor()),
              format: pdfStringFormat,
            );
            dynamic layoutResult = textElement.draw(
              page: page,
              format: layoutFormat,
              bounds: Rect.fromLTWH(
                _fromCm(_textLeft - _marginLeft),
                _fromCm(_textTop - _marginTop),
                _fromCm(_colWidth),
                _fromCm(_colHeight),
              ),
            );
            remainingText = layoutResult.remainder?.trim();

            if (remainingText != null && remainingText.isNotEmpty) {
              textElement = PdfTextElement(
                text: remainingText,
                font: _robotoRegular10,
                brush: PdfSolidBrush(_textColor.toPdfColor()),
                format: pdfStringFormat,
              );

              layoutResult = textElement.draw(
                page: page,
                format: layoutFormat,
                bounds: Rect.fromLTWH(
                  _fromCm(_textLeft - _marginLeft + _colWidth + _colSpace),
                  _fromCm(_textTop - _marginTop),
                  _fromCm(_colWidth),
                  _fromCm(_colHeight),
                ),
              );
              remainingText = layoutResult.remainder?.trim();

              if (remainingText != null && remainingText.isNotEmpty) {
                pageForSlide++;
                page = document.pages.add();
                graphics = page.graphics;

                _printHeader(
                    page, briefingName, slideName, lastEdit, pageForSlide);
              }
            }
          }

          // _columnOneContent(
          //   page,
          //   (g) => _textInto(g, slide.content, _robotoRegular10),
          //   // (PdfGraphics g) => textElement.draw(
          //   //   graphics: g,
          //   //   bounds:
          //   //       Rect.fromLTWH(0, 0, g.clientSize.width, g.clientSize.height),
          //   // ),
          // );
          break;
        case SlideType.Chart:
        case SlideType.Donut:
        case SlideType.Funnel:
          RenderRepaintBoundary boundary =
              renderKeys[i].currentContext?.findRenderObject();

          dart_ui.Image image = await boundary.toImage(pixelRatio: 2.0);
          final imageBytes =
              (await image.toByteData(format: dart_ui.ImageByteFormat.png))
                  .buffer
                  .asUint8List();
          final pdfBitmap = PdfBitmap(imageBytes);

          _columnOneContent(page, (g) => _imageInto(g, pdfBitmap));

          _notesAndComments(page, slide);

          break;
        case SlideType.MinimumViableProduct:
          _contentInColumns(
            page,
            (maxW) => _contentPartsFor(slide, maxW),
            null,
            verticalGen: (height) => _verticalSeperator(
              height,
              color: Colors.grey,
              type: _SeparatorType.DashedLine,
            ),
            numColumns: 1,
            colWidth: 13.9,
            verticalGenPosition: 13.9 / 2,
          );

          break;
        case SlideType.SwotAnalysis:
          break;

        // two column basic layout
        case SlideType.Table:
          _contentInColumns(
            page,
            (maxW) => _contentPartsFor(slide, maxW),
            (maxW) => _separator(
              maxW,
              type: _SeparatorType.DashedLine,
              color: Colors.grey,
            ),
            verticalGen: (maxH) => _verticalSeperator(
              maxH,
              type: _SeparatorType.DashedLine,
              color: Colors.grey,
            ),
            verticalGenPosition: 3.2,
          );
          break;

        case SlideType.Timeline:
          _contentInColumns(
            page,
            (w) => _contentPartsFor(slide, w),
            null,
            verticalGen: (height) => _verticalSeperator(
              height,
              color: Colors.grey,
            ),
            verticalGenPosition: 3.1,
          );
          break;
        case SlideType.Personas:
          _contentInColumns(
            page,
            (w) => _contentPartsFor(slide, w),
            (w) => _separator(
              w,
              color: Colors.grey,
              type: _SeparatorType.DashedLine,
            ),
          );
          break;
        case SlideType.Journey:
        case SlideType.BusinessIdeaPlan:
          _box(page, 3.1, 6.0, 14.8, 19.5,
              (g) => g.drawString('Column one', _robotoRegular10));
          _box(page, 15.3, 6.0, 28, 19.5,
              (g) => g.drawString('Column two', _robotoRegular10));
          break;

        // very standalone layout
        case SlideType.Images:
          break;
        case SlideType.Checklist:
          _contentInColumns(
            page,
            (w) => _contentPartsFor(slide, w),
            (w) => _separator(
              w, /* type: _SeparatorType.DashedLine */
            ),
            // numColumns: 3,
            // colWidth: 6.9,
            colSpacing: 0.7,
          );
          break;

        // still unknown
        case SlideType.Bars:
          break;
      }

      // final pageCounterMeasure = _oswaldLight15.measureString(pageCounter);
      // // print('h = ${graphics.clientSize.height}');
      // page.graphics.drawString(
      //   pageCounter,
      //   _oswaldLight15,
      //   bounds: Rect.fromLTWH(
      //     leftStart,
      //     pageCounterPositionTop,
      //     pageCounterMeasure.width,
      //     pageCounterMeasure.height,
      //   ),
      // );

      // graphics.drawLine(
      //   PdfPen(PdfColor(30, 30, 30), width: 0.3),
      //   Offset(leftStart, linePositionTop),
      //   Offset(leftStart + lineWidth, linePositionTop),
      // );

      //final slideNameMeasure = _oswaldLight20.measureString(slideName);

      // graphics.drawString(
      //   slideName,
      //   _oswaldLight15,
      //   bounds: Rect.fromLTWH(
      //     leftStart,
      //     slideNamePositionTop,
      //     slideNameMeasure.width,
      //     slideNameMeasure.height,
      //   ),
      // );

      // and now the content

      // if (slide.type == SlideType.Text) {
      // PdfTextElement(
      //   text: slide.content,
      //   font: robotoRegular10,
      //   format: PdfStringFormat(
      //     lineSpacing: 6.2,
      //     //alignment: PdfTextAlignment.justify,
      //   ),
      // ).draw(
      //   page: page,
      //   bounds: Rect.fromLTWH(
      //     leftStart,
      //     contentPositionTop,
      //     page.graphics.clientSize.width / 2,
      //     page.graphics.clientSize.height - contentPositionTop,
      //   ),
      // );
      // } else if (slide.content?.isNotEmpty == true) {
      //   final double notesAndCommentsLeft = 495;
      //
      //   page.graphics.drawString(
      //     'NOTES & COMMENTS',
      //     _oswaldMedium14,
      //     bounds: Rect.fromLTWH(
      //       notesAndCommentsLeft,
      //       130,
      //       200,
      //       50,
      //     ),
      //   );
      //
      //   PdfTextElement(
      //     text: slide.content,
      //     font: _robotoRegular105,
      //     format: PdfStringFormat(
      //       lineSpacing: 2.5,
      //     ),
      //   ).draw(
      //     page: page,
      //     bounds: Rect.fromLTWH(
      //       notesAndCommentsLeft,
      //       166,
      //       250,
      //       350,
      //     ),
      //   );
      // }

      // if (slide.type == SlideType.Timeline) {
      //   final double leftTimelineLine1 = 136;

      //   final linePen = PdfPen(
      //     PdfColor(180, 180, 180),
      //     width: 0.6,
      //     //dashStyle: PdfDashStyle.dashDotDot,
      //     //dashStyle: PdfDashStyle.custom,
      //   );
      //   linePen.dashPattern = [10.0, 4.0];

      //   graphics.drawLine(
      //     linePen,
      //     Offset(leftTimelineLine1, contentPositionTop),
      //     Offset(leftTimelineLine1, page.graphics.clientSize.height - 20),
      //   );
      // }

      if (slide.type == SlideType.Chart ||
          slide.type == SlideType.Donut ||
          slide.type == SlideType.Funnel) {
        // final double maxWidth = 380;
        // final double maxHeight =
        //     page.graphics.clientSize.height - contentPositionTop;
        // final maxRatio = maxWidth / maxHeight;
        //
        // RenderRepaintBoundary boundary =
        //     renderKeys[i].currentContext?.findRenderObject();
        //
        // dart_ui.Image image = await boundary.toImage(pixelRatio: 2.0);
        // final imageBytes =
        //     (await image.toByteData(format: dart_ui.ImageByteFormat.png))
        //         .buffer
        //         .asUint8List();
        // final pdfBitmap = PdfBitmap(imageBytes);
        // final pdfBitmapRatio = pdfBitmap.width / pdfBitmap.height;
        //
        // final fitWidth =
        //     (pdfBitmapRatio > maxRatio) ? maxWidth : pdfBitmapRatio * maxHeight;
        // final fitHeight =
        //     (pdfBitmapRatio > maxRatio) ? maxWidth / pdfBitmapRatio : maxHeight;
        //
        // page.graphics.drawImage(
        //     pdfBitmap,
        //     Rect.fromLTWH(
        //       leftStart,
        //       contentPositionTop,
        //       fitWidth,
        //       fitHeight,
        //     ));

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

      if (slide.type == SlideType.Table && false) {
        var columnOffsetFactor = 0;
        final columnOffsetValue = 376;

        final contentFont = _robotoRegular10;
        final headerFont = _robotoBold12;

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
          slide.type != SlideType.Timeline &&
          slide.type != SlideType.Personas &&
          slide.type != SlideType.Chart &&
          slide.type != SlideType.Donut &&
          slide.type != SlideType.Checklist &&
          slide.type != SlideType.MinimumViableProduct &&
          slide.type != SlideType.Funnel) {
        page.graphics.rotateTransform(-42);

        final now = DateTime.now();
        final obd = (now.month == 12 && now.day == 11);

        final nyiString =
            obd ? 'HAPPY BIRTHDAY OLIVER !' : 'NOT YET IMPLEMENTED';

        page.graphics.drawString(
          nyiString,
          obd ? _oswaldMedium18 : _oswaldLight20,
          brush: obd ? PdfBrushes.goldenrod : PdfBrushes.khaki,
          // pen: obd ? PdfPens.darkGoldenrod : PdfPens.khaki,
          bounds: Rect.fromLTWH(-50, 360, 400, 400),
        );

        page.graphics.rotateTransform(42);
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

      // print('show overlay on page $i');
      // _showOverlayOn(page);
    }
  }

  void _printHeader(PdfPage page, String briefingName, String slideName,
      String lastEdit, int pageForSlide) {
    // Title
    _printStringOnto(
        page, briefingName, _oswaldMedium21, _textLeft, _briefingNameTop,
        color: _headersColor);

    // Slide Name
    _printStringOnto(
      page,
      (pageForSlide == 1) ? slideName : '$slideName /$pageForSlide',
      _oswaldLight20,
      _textLeft,
      _slideNameTop,
      color: _headersColor,
    );

    // Last Edit
    _printStringOnto(
      page,
      lastEdit,
      _oswaldLight11,
      double.nan,
      _lastEditTop,
      color: _headersColor,
      right: _lastEditRight,
    );
    // Horizontal Line
    _drawLineOnto(page, _decoLineLeft, _decoLineTop,
        _decoLineLeft + _decoLineLength, _decoLineTop,
        color: _decoLineColor, width: 0.5);
  }

  // void _showOverlayOn(PdfPage page) {
  //   // final graphics = page.graphics;
  //   // final gs = graphics.save();
  //
  //   // graphics.setTransparency(0.8);
  //   // graphics.drawRectangle(
  //   //   brush: PdfBrushes.white,
  //   //   bounds: Rect.fromPoints(Offset.zero,
  //   //       Offset(graphics.clientSize.width, graphics.clientSize.height)),
  //   // );
  //   // graphics.restore(gs);
  //
  //   // _descriptiveBox(page, 'Briefing Name', 2.9, 1.8, 14.1, 0.8);
  //   // _descriptiveBox(page, 'Page Number', 2.9, 2.85, 14.1, 0.5);
  //
  //   // _descriptiveBox(page, 'Slide Name', 2.9, 4.4, 14.1, 0.5);
  //
  //   // _descriptiveBox(page, 'Nodes Header', 18.9, 6.1, 9, 0.5);
  //   // _descriptiveBox(page, 'Notes', 18.9, 7.3, 9, 11);
  //
  //   // _descriptiveBox(page, 'Content Area', 2.9, 6, 14.1, _fromCm(12));
  // }

  // void _descriptiveBox(PdfPage page, String s, double left, double top,
  //     double width, double height) {
  //   final graphics = page.graphics;
  //
  //   final text =
  //       '$s, left ${left.toStringAsFixed(2)} cm, top ${top.toStringAsFixed(2)} cm';
  //   final font = PdfStandardFont(PdfFontFamily.timesRoman, 8);
  //   final textSize = font.measureString(text);
  //
  //   graphics.drawRectangle(
  //       pen: PdfPens.gray,
  //       bounds: Rect.fromLTWH(
  //         _fromCm(left - _marginLeft),
  //         _fromCm(top - _marginTop),
  //         _fromCm(width),
  //         _fromCm(height),
  //       ));
  //   graphics.drawString(
  //     text,
  //     font,
  //     brush: PdfBrushes.gray,
  //     bounds: Rect.fromLTWH(
  //         _fromCm(left + width - _marginLeft) - textSize.width,
  //         _fromCm(top - _marginTop),
  //         textSize.width + 2,
  //         textSize.height + 2),
  //   );
  // }

  void _printStringOnto(
    PdfPage page,
    String s,
    PdfTrueTypeFont font,
    double left,
    double top, {
    double right,
    Color color = Colors.black,
    double w,
  }) {
    final measure = font.measureString(s);

    final stringLeft = (right == null)
        ? _fromCm(left - _marginLeft)
        : page.size.width -
            _fromCm(_marginLeft) -
            _fromCm(right) -
            measure.width;

    final containingBox = Rect.fromLTWH(
      stringLeft,
      _fromCm(top - _marginTop),
      _fromCm(w) ?? measure.width + 1,
      measure.height + 1,
    );

    page.graphics.drawString(
      s,
      font,
      bounds: containingBox,
      brush: PdfSolidBrush(color.toPdfColor()),
    );

    if (_boundBoxColor != null) {
      final pen = PdfPen(_boundBoxColor.toPdfColor(), width: 0.5);
      page.graphics.drawRectangle(pen: pen, bounds: containingBox);
    }
  }

  void _drawLineOnto(
    PdfPage page,
    double left,
    double top,
    double left2,
    double top2, {
    Color color = Colors.black,
    double width = 1.0,
  }) {
    final pen = PdfPen(color.toPdfColor(), width: width);
    page.graphics.drawLine(
      pen,
      Offset(_fromCm(left - _marginLeft), _fromCm(top - _marginTop)),
      Offset(_fromCm(left2 - _marginLeft), _fromCm(top2 - _marginTop)),
    );
  }

  void _columnOneContent(PdfPage page, void Function(PdfGraphics) draw) {
    _box(page, 3.1, 6.0, 17.0, 19.5, draw);
  }

  void _box(PdfPage page, double left, double top, double left2, double top2,
      void Function(PdfGraphics g) draw) {
    final containingBox = Rect.fromLTWH(_fromCm(left - _marginLeft),
        _fromCm(top - _marginTop), _fromCm(left2 - left), _fromCm(top2 - top));

    if (_boundBoxColor != null) {
      final pen = PdfPen(_boundBoxColor.toPdfColor(), width: 0.5);
      page.graphics.drawRectangle(pen: pen, bounds: containingBox);
    }

    final template = PdfTemplate(_fromCm(left2 - left), _fromCm(top2 - top));
    draw(template.graphics);
    page.graphics.drawPdfTemplate(
      template,
      Offset(_fromCm(left - _marginLeft), _fromCm(top - _marginTop)),
    );
  }

  _textInto(PdfGraphics g, String text, PdfFont font,
      {double lineSpacing = 6.2, bool justify = false}) {
    final textElement = PdfTextElement(
      text: text,
      font: font,
      format: PdfStringFormat(
        lineSpacing: lineSpacing,
        alignment: justify ? PdfTextAlignment.justify : PdfTextAlignment.left,
      ),
    );
    textElement.draw(
      graphics: g,
      bounds: Rect.fromLTWH(0, 0, g.clientSize.width, g.clientSize.height),
    );
  }

  _imageInto(PdfGraphics g, PdfBitmap bitmap) {
    final maxWidth = g.clientSize.width;
    final maxHeight = g.clientSize.height;
    final maxRatio = maxWidth / maxHeight;

    final bitmapRatio = bitmap.width / bitmap.height;

    final fitWidth =
        (bitmapRatio > maxRatio) ? maxWidth : bitmapRatio * maxHeight;
    final fitHeight =
        (bitmapRatio > maxRatio) ? maxWidth / bitmapRatio : maxHeight;

    final leftOffset = (fitWidth == maxWidth) ? 0.0 : (maxWidth - fitWidth) / 2;

    g.drawImage(bitmap, Rect.fromLTWH(leftOffset, 0, fitWidth, fitHeight));
  }

  void _notesAndComments(PdfPage page, Slide slide) {
    if (slide.content?.isNotEmpty == true) {
      _printStringOnto(page, 'NOTES & COMMENTS', _oswaldMedium14, 18.9, 6.0,
          w: 9.1);
      _box(
        page,
        18.9,
        7.3,
        28.0,
        19.5,
        (g) => _textInto(g, slide.content, _robotoRegular103, lineSpacing: 2.5),
      );
    }
  }

  PdfTemplate _separator(
    double maxWidth, {
    _SeparatorType type = _SeparatorType.SolidLine,
    Color color = Colors.black,
  }) {
    final sep = PdfTemplate(maxWidth, 1);
    final pen = PdfPen(color.toPdfColor(), width: 1);
    if (type == _SeparatorType.DashedLine) {
      pen.dashPattern = [_fromCm(0.2), _fromCm(0.1)];
    }
    sep.graphics.drawLine(pen, Offset.zero, Offset(maxWidth, 0));
    return sep;
  }

  PdfTemplate _verticalSeperator(
    double maxHeight, {
    _SeparatorType type = _SeparatorType.SolidLine,
    Color color = Colors.black,
  }) {
    final sep = PdfTemplate(10, maxHeight);
    final pen = PdfPen(color.toPdfColor(), width: 1.0);
    if (type == _SeparatorType.DashedLine) {
      pen.dashPattern = [_fromCm(0.2), _fromCm(0.1)];
    }
    sep.graphics.drawLine(pen, Offset.zero, Offset(0, maxHeight));
    return sep;
  }

  double _textHeight(String s, PdfFont font, double maxWidth) {
    final measure = font.measureString(s);
    final numRows = (measure.width / maxWidth).ceil();
    return numRows * measure.height;
  }

  List<PdfTemplate> _contentPartsFor(Slide slide, double maxWidth) {
    if (slide.type == SlideType.Checklist) {
      final checklistSlide = slide as ChecklistSlide;

      final _verticalPadding = _fromCm(0.4);
      final _iconSpaceWidth = _fromCm(1.1);

      return checklistSlide.items.map((item) {
        final textHeight = _textHeight(
            item.name, _robotoRegular10, maxWidth - _iconSpaceWidth);
        final height = textHeight + 2 * _verticalPadding;
        final t = PdfTemplate(maxWidth, height);

        if (item.checked) {
          t.graphics.setTransparency(0.3);
        }

        t.graphics.drawString(item.name, _robotoRegular10,
            bounds: Rect.fromLTWH(_iconSpaceWidth, _verticalPadding,
                maxWidth - _iconSpaceWidth, textHeight));

        t.graphics.drawImage(
          item.checked ? _checkedBitmap : _uncheckedBitmap,
          Rect.fromLTWH(0, (height - 18) / 2, 18, 18),
        );

        return t;
      }).toList();
    }

    if (slide.type == SlideType.MinimumViableProduct) {
      final mvpSlide = slide as MinimumViableProductSlide;

      final itMust = mvpSlide.mustHaves.iterator;
      final itNice = mvpSlide.niceToHaves.iterator;

      final _middlePadding = _fromCm(0.7);
      final _rowPaddingVertical = _fromCm(0.45);
      final _maxWidthInColumn = maxWidth / 2 - _middlePadding;
      bool alternate = false;

      List<PdfTemplate> templates = [];

      final _headerHeight =
          _textHeight('MUST-HAVE', _oswaldMedium14, _maxWidthInColumn);
      final header =
          PdfTemplate(maxWidth, _headerHeight + _rowPaddingVertical + 1);
      header.graphics.drawString('MUST-HAVE', _oswaldMedium14,
          bounds: Rect.fromLTWH(0, 0, _maxWidthInColumn, double.infinity));
      header.graphics.drawString('NICE-TO-HAVE', _oswaldMedium14,
          bounds: Rect.fromLTWH(maxWidth / 2 + _middlePadding, 0,
              _maxWidthInColumn, double.infinity));

      header.graphics.drawPdfTemplate(
          _separator(
            maxWidth,
            type: _SeparatorType.DashedLine,
            color: Colors.grey,
          ),
          Offset(0, _headerHeight + _rowPaddingVertical));

      templates.add(header);

      bool must = itMust.moveNext();
      bool nice = itNice.moveNext();
      while (must || nice) {
        final color =
            alternate ? ColorPalette.alternateRowTextColor : Colors.black;
        final brush = PdfSolidBrush(color.toPdfColor());

        var mustHeight = must
            ? _textHeight(itMust.current, _robotoRegular10, _maxWidthInColumn)
            : 0.0;
        var niceHeight = nice
            ? _textHeight(itNice.current, _robotoRegular10, _maxWidthInColumn)
            : 0.0;

        final rowHeight = 2 * _rowPaddingVertical +
            ((mustHeight > niceHeight) ? mustHeight : niceHeight);

        final t = PdfTemplate(maxWidth, rowHeight);
        if (must) {
          t.graphics.drawString(itMust.current, _robotoRegular10,
              brush: brush,
              bounds: Rect.fromLTWH(
                  0, _rowPaddingVertical, _maxWidthInColumn, double.infinity));
        }
        if (nice) {
          t.graphics.drawString(itNice.current, _robotoRegular10,
              brush: brush,
              bounds: Rect.fromLTWH(maxWidth / 2 + _middlePadding,
                  _rowPaddingVertical, _maxWidthInColumn, double.infinity));
        }
        templates.add(t);

        must = itMust.moveNext();
        nice = itNice.moveNext();
        alternate = !alternate;
      }

      return templates;
    }

    if (slide.type == SlideType.Personas) {
      final personasSlide = slide as PersonasSlide;
      final margin = _fromCm(1.4);
      final textPaddingTop = _fromCm(0.3);
      return personasSlide.personas.map((persona) {
        final name = persona.name.toUpperCase();
        final textHeight =
            _textHeight(persona.story, _robotoRegular10, maxWidth * 0.8);
        final nameHeight = _textHeight(name, _oswaldMedium14, maxWidth * 0.8);

        final t = PdfTemplate(
            maxWidth, textHeight + nameHeight + margin + textPaddingTop);

        t.graphics.drawString(
          String.fromCharCode(persona.avatarCodePoint),
          _icons36,
          bounds: Rect.fromLTWH(_fromCm(0.3), margin / 2, 70, 70),
        );

        t.graphics.drawString(name, _oswaldMedium14,
            bounds: Rect.fromLTWH(
              0.2 * maxWidth,
              margin / 2,
              0.8 * maxWidth + 1,
              nameHeight + 1,
            ));

        t.graphics.drawString(
          persona.story,
          _robotoRegular10,
          bounds: Rect.fromLTWH(
            0.2 * maxWidth,
            margin / 2 + nameHeight + textPaddingTop,
            0.8 * maxWidth + 1,
            textHeight + 1,
          ),
        );

        return t;
      }).toList();
    }

    if (slide.type == SlideType.Table || slide.type == SlideType.Timeline) {
      List<HeaderAndContent> tableRows;
      if (slide.type == SlideType.Table) {
        tableRows = (slide as TableSlide).tableRows;
      } else {
        tableRows = (slide as TimelineSlide).tableRows;
      }
      final paddingTopBottom = _fromCm(0.7);

      bool alternate = false;
      return tableRows.map((e) {
        final color = (SlideType.Table == slide.type)
            ? Colors.black
            : (alternate ? ColorPalette.alternateRowTextColor : Colors.black);
        final coloredBrush = PdfSolidBrush(color.toPdfColor());

        // final s = _robotoRegular10.measureString(e.content);
        // final numRows = (s.width / (maxWidth * 0.66)).ceil();
        // final totHeight = numRows * (s.height);
        final totHeight =
            _textHeight(e.content, _robotoRegular10, maxWidth * 0.66);

        final sHead = _robotoBold12.measureString(e.header);

        final t = PdfTemplate(maxWidth, totHeight + paddingTopBottom);
        t.graphics.drawString(e.header, _robotoBold12,
            brush: coloredBrush,
            bounds: Rect.fromLTWH(
                0,
                (paddingTopBottom + totHeight - sHead.height) / 2,
                double.infinity,
                double.infinity));

        t.graphics.drawString(
          e.content,
          _robotoRegular10,
          brush: coloredBrush,
          bounds: Rect.fromLTWH(0.33 * maxWidth, paddingTopBottom / 2,
              0.66 * maxWidth, double.infinity),
        );

        if (slide.type == SlideType.Timeline) {
          t.graphics.drawEllipse(
            Rect.fromCircle(
              center: Offset(
                  _fromCm(3.1) + 0.25, (totHeight + paddingTopBottom) / 2),
              radius: _fromCm(0.1),
            ),
            brush: coloredBrush,
          );
          alternate = !alternate;
        }

        return t;
      }).toList();
    }

    return [];
  }

  void _contentInColumns(
    PdfPage page,
    List<PdfTemplate> Function(double) contentGen,
    PdfTemplate Function(double) separatorGen, {
    PdfTemplate Function(double) verticalGen,
    double verticalGenPosition,
    int numColumns = 2,
    double colSpacing = 0.5,
    double colWidth = 11.7,
  }) {
    final colHeight = 13.5;

    const leftInset = 3.1;
    const topInset = 6.0;

    int startIndex = 0;
    double usedHeight = 0.0;
    int currentColumn = 0;

    final content = contentGen(_fromCm(colWidth));
    final separator =
        (separatorGen != null) ? separatorGen(_fromCm(colWidth)) : null;

    verticalGenPosition ??= colWidth / 2 * 1 / _fromCm(1);

    for (int i = 0; i < content.length; i++) {
      // print('content $i has height ${content[i].size.height}');
      // print('usedHeight = $usedHeight / available = ${_fromCm(colHeight)}');
      final c = content[i];
      final lastContent = (i == content.length - 1);
      // TODO re-think this: if last content is too large, it has to go to other col!
      if ((usedHeight + c.size.height > _fromCm(colHeight)) || lastContent) {
        // how tall is the content?
        final contentHeight = (lastContent)
            ? (usedHeight + c.size.height + (separator?.size?.height ?? 0))
            : usedHeight;
        final lastOneShouldGoIntoItsOwnColumn =
            (contentHeight > _fromCm(colHeight));
        //print('last one should go into next? $lastOneShouldGoIntoItsOwnColumn');

        if (currentColumn < numColumns) {
          _box(
            page,
            leftInset + currentColumn * (colWidth + colSpacing),
            topInset,
            leftInset + currentColumn * (colWidth + colSpacing) + colWidth,
            topInset + colHeight,
            (g) {
              if (verticalGen != null) {
                g.drawPdfTemplate(
                  verticalGen(contentHeight),
                  Offset(_fromCm(verticalGenPosition), 0),
                );
              }
              double runningOffset = 0.0;
              g.drawPdfTemplate(content[startIndex], Offset.zero);
              runningOffset += content[startIndex].size.height;
              final sublistEnd =
                  (lastContent && !lastOneShouldGoIntoItsOwnColumn)
                      ? content.length
                      : i;
              content.sublist(startIndex + 1, sublistEnd).forEach((template) {
                if (separator != null) {
                  g.drawPdfTemplate(separator, Offset(0, runningOffset));
                  runningOffset += separator.size.height;
                }
                g.drawPdfTemplate(template, Offset(0, runningOffset));
                runningOffset += template.size.height;
              });
            },
          );
          // print('box drawn.');

          currentColumn += 1;
          usedHeight = c.size.height;
          startIndex = i;
          if (lastOneShouldGoIntoItsOwnColumn) {
            i = i - 1; // caution, this is hacky!
          }
        }
      } else {
        usedHeight += (separator?.size?.height ?? 0) + c.size.height;
      }
    }
  }
}

enum _SeparatorType {
  SolidLine,
  DashedLine,
}

extension ColorTranslation on Color {
  PdfColor toPdfColor() =>
      PdfColor(this.red, this.green, this.blue, this.alpha);
}
