import 'dart:io';
import 'dart:math' as math show max;
import 'dart:typed_data';
import 'dart:ui' as dart_ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/business_idea_slide.dart';
import 'package:ppp/data/model/slides/checklist_slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/data/model/slides/journey_slide.dart';
import 'package:ppp/data/model/slides/minimum_viable_product_slide.dart';
import 'package:ppp/data/model/slides/personas_slide.dart';
import 'package:ppp/data/model/slides/table_slide.dart';
import 'package:ppp/data/model/slides/timeline_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class PdfGenerator {
  final __left = 87.0;
  final __top = 45.0;
  final __right = 44.0;
  final __bottom = 89.0;

  final __topBriefingName = 0.0;
  final __topSlideName = 28.0;
  final __topLastEdit = 39.0;
  final __headersColor = Color(0xff171717);

  final __decoProjection = 43.0;
  final __decoLineLength = 754.0;
  final __decoTop = 64.0;
  final __decoLineColor = Color(0xff8A8A8A);

  final __topContent = 95.0;

  final __columnWidth = 324.0;
  final __columnSpacer = 63.0;

  final __cellMinHeight = 43.4375; //39.0;
  final __cellTopBottomPad = 10.0;

  final __cellHeaderWidth = 110.0; //90.0;
  final __cellDividerWidth = 40.0;
  //includes the padding left of the content //8.0;

  final __textBrush = PdfSolidBrush(Color(0xff2E2B2C).toPdfColor());

  final __rowBrush = PdfSolidBrush(Color(0xff2E2B2C).toPdfColor());
  final __alternateRowBrush = PdfSolidBrush(Color(0xff78645E).toPdfColor());
  final __verticalLinePen = PdfPen(Color(0xff8A8A8A).toPdfColor(), width: 0.5);

  final __checklistCheckedBrush = PdfSolidBrush(Color(0xffD3C5B5).toPdfColor());
  final __checklistUncheckedBrush =
      PdfSolidBrush(Color(0xff2E2B2C).toPdfColor());

  final __mvpColumnWidth = 170.0;
  final __mvpSpacer = 51.0;

  final __personaTextLeft = 66.0;
  final __personaMinHeight = 94.0;
  final __personaAvatarSize = 50.0;
  final __personaAvatarBackgroundBrush =
      PdfSolidBrush(Color(0xffF1F0EE).toPdfColor());

  final __symbolsSize = 16.0;

  final __notesAndCommentsWidth = 245.0;

  final PdfPen? ___debugBoxPen = null; //PdfPens.brown;

  PdfTemplate? _overflow;
  void _setupOverflowIcon() {
    _overflow = PdfTemplate(18, 18);

    // _overflow.graphics.drawRectangle(
    //   pen: PdfPens.red,
    //   bounds: Rect.fromLTWH(0, 0, 18, 18),
    // );

    _overflow!.graphics!.rotateTransform(180);
    _overflow!.graphics!.drawString(
      String.fromCharCode(PppIcons.ui_undo.codePoint),
      _icons16,
      // brush: PdfSolidBrush(Color(0xff8A8A8A).toPdfColor()),
      // pen: __verticalLinePen,
      bounds: Rect.fromLTWH(-18 + 4.0, -18, 18, 18),
    );
  }

  Future<void> printBriefing({
    required int id,
    required Repository repository,
    List<GlobalKey?>? renderKeys,
    double pixelRatio = 2.0,
  }) async {
    final briefing = await (repository.getBriefing(id));
    if (briefing == null) {
      return null;
    }

    final briefingName = '${briefing.name.toUpperCase()}';
    final slides = await repository.getAllSlidesForBriefing(id);

    await _setupFonts();
    _setupOverflowIcon();

    for (int i = 0; i < slides.length; i += 1) {
      final slide = slides[i];
      final slideName = slide.name.toUpperCase();
      String lastEdit =
          'LAST EDIT ${slide.lastEdit!.day.toString().padLeft(2, '0')}.${slide.lastEdit!.month.toString().padLeft(2, '0')}.${slide.lastEdit!.year}';

      PdfPage page = _newSlide(briefingName, slideName, lastEdit);

      await _fillContent(
        slide: slide,
        page: page,
        addPage: _addPageForSlide,
      );

      if ((const [
        SlideType.Chart,
        SlideType.Donut,
        SlideType.Funnel,
      ]).contains(slide.type)) {
        RenderRepaintBoundary boundary = renderKeys![i]!
            .currentContext
            ?.findRenderObject() as RenderRepaintBoundary;

        dart_ui.Image image = await boundary.toImage(pixelRatio: pixelRatio);
        final imageBytes =
            (await image.toByteData(format: dart_ui.ImageByteFormat.png))!
                .buffer
                .asUint8List();
        final pdfBitmap = PdfBitmap(imageBytes);
        final bmpWidth = pdfBitmap.width;
        final bmpHeight = pdfBitmap.height;

        final availableWidth =
            page.size.width - (__left + __right + __notesAndCommentsWidth);

        double maxHeight = page.size.height - (__top + __topContent + __bottom);
        double maxWidth = 385.5; // as per spec?

        switch (slide.type) {
          case SlideType.Funnel:
            maxWidth = 240.56;
            break;
          case SlideType.Donut:
            maxWidth = 310.0;
            break;
          case SlideType.Chart:
            break;
          default:
        }

        double scaleFactor = 1.0;
        final widthRatio = bmpWidth / maxWidth;
        final heightRatio = bmpHeight / maxHeight;

        scaleFactor = 1.0 / math.max(widthRatio, heightRatio);

        double leftOffset = (availableWidth - bmpWidth * scaleFactor) / 2;
        leftOffset = 0.0;

        // page.graphics.drawRectangle(
        //   bounds: Rect.fromLTWH(
        //     __left,
        //     __top + __topContent,
        //     availableWidth,
        //     maxHeight,
        //   ),
        //   pen: PdfPens.blue,
        // );
        //
        // page.graphics.drawRectangle(
        //   brush: PdfBrushes.whiteSmoke,
        //   bounds: Rect.fromLTWH(__left, __top + __topContent,
        //       bmpWidth * scaleFactor, bmpHeight * scaleFactor),
        // );

        page.graphics.drawImage(
            pdfBitmap,
            Rect.fromLTWH(
              __left + leftOffset,
              __top + __topContent,
              bmpWidth * scaleFactor,
              bmpHeight * scaleFactor,
            ));
      }
    }
  }

  int _pageHeaderSlidePageCounter;
  late String _pageHeaderBriefingName;
  late String _pageHeaderSlideName;
  late String _pageHeaderLastEdit;

  PdfPage _newSlide(String briefingName, String slideName, String lastEdit) {
    _pageHeaderBriefingName = briefingName;
    _pageHeaderSlideName = slideName;
    _pageHeaderLastEdit = lastEdit;
    _pageHeaderSlidePageCounter = 1;

    final page = document.pages.add();

    _printHeader(page);
    return page;
  }

  PdfPage _addPageForSlide() {
    _pageHeaderSlidePageCounter += 1;
    final page = document.pages.add();
    _printHeader(page);
    return page;
  }

  void _printHeader(PdfPage page) {
    final PdfBrush headerBrush = PdfSolidBrush(__headersColor.toPdfColor());

    page.graphics.drawString(_pageHeaderBriefingName, _oswaldMedium21,
        brush: headerBrush,
        bounds: Rect.fromLTWH(__left, __top + __topBriefingName,
            double.infinity, double.infinity));

    final slideName = (_pageHeaderSlidePageCounter == 1)
        ? _pageHeaderSlideName
        : '$_pageHeaderSlideName /$_pageHeaderSlidePageCounter';
    page.graphics.drawString(slideName, _oswaldLight20,
        brush: headerBrush,
        bounds: Rect.fromLTWH(
            __left, __top + __topSlideName, double.infinity, double.infinity));

    final lastEditWidth =
        _oswaldLight11.measureString(_pageHeaderLastEdit).width;
    page.graphics.drawString(_pageHeaderLastEdit, _oswaldLight11,
        brush: headerBrush,
        bounds: Rect.fromLTWH(page.size.width - __right - lastEditWidth,
            __top + __topLastEdit, double.infinity, double.infinity));

    final PdfPen linePen = PdfPen(__decoLineColor.toPdfColor(), width: 0.5);
    page.graphics.drawLine(
        linePen,
        Offset(__left - __decoProjection, __top + __decoTop),
        Offset(
            __left - __decoProjection + __decoLineLength, __top + __decoTop));

    if (___debugBoxPen != null) {
      page.graphics.drawLine(
          ___debugBoxPen!,
          Offset(0, page.size.height - __bottom),
          Offset(page.size.width, page.size.height - __bottom));
    }
  }

  Future<void> _fillContent({
    required Slide slide,
    PdfPage? page,
    PdfPage Function()? addPage,
  }) async {
    PdfPage? currentPage;

    if (slide.type == SlideType.Text) {
      String? text = slide.content;

      final spacing = 18.0 - _robotoRegular10!.height;

      final pdfStringFormat = PdfStringFormat(
        lineSpacing: spacing,
        alignment: PdfTextAlignment.justify,
      );

      final pdfLayoutFormat = PdfLayoutFormat(
        layoutType: PdfLayoutType.onePage,
        breakType: PdfLayoutBreakType.fitColumnsToPage,
      );

      final textColHeight =
          page!.size.height - (__top + __topContent + __bottom);

      while (text != null && text.isNotEmpty) {
        currentPage = (currentPage == null) ? page : addPage!();

        PdfTextElement textElement = PdfTextElement(
          text: text,
          font: _robotoRegular10,
          brush: __textBrush,
          format: pdfStringFormat,
        );
        dynamic layoutResult = textElement.draw(
          page: currentPage,
          format: pdfLayoutFormat,
          bounds: Rect.fromLTWH(
              __left, __top + __topContent, __columnWidth, textColHeight),
        );
        text = layoutResult?.remainder?.trim();

        if (text != null && text.isNotEmpty) {
          textElement = PdfTextElement(
            text: text,
            font: _robotoRegular10,
            brush: __textBrush,
            format: pdfStringFormat,
          );
          layoutResult = textElement.draw(
            page: currentPage,
            format: pdfLayoutFormat,
            bounds: Rect.fromLTWH(__left + __columnWidth + __columnSpacer,
                __top + __topContent, __columnWidth, textColHeight),
          );
          text = layoutResult?.remainder?.trim();
        }
      }
    } else {
      if (slide.content != null && slide.content!.isNotEmpty) {
        final notesCommentsHeadHeight = 42.0;
        final notesCommentsLeft =
            page!.size.width - __right - __notesAndCommentsWidth;
        // print Notes And Comments...
        page.graphics.drawString(
          'NOTES & COMMENTS',
          _oswaldMedium13,
          bounds: Rect.fromLTWH(
            notesCommentsLeft,
            __top + __topContent,
            __notesAndCommentsWidth,
            notesCommentsHeadHeight,
          ),
        );

        page.graphics.drawString(
          slide.content!,
          _robotoRegular10!,
          bounds: Rect.fromLTWH(
            notesCommentsLeft,
            __top + __topContent + notesCommentsHeadHeight,
            __notesAndCommentsWidth,
            page.size.height - (__top + __topContent + notesCommentsHeadHeight),
          ),
        );
      }
    }

    if ((const [
      SlideType.Timeline,
      SlideType.Table,
      SlideType.Checklist,
      SlideType.MinimumViableProduct,
      SlideType.Personas,
      SlideType.BusinessIdeaPlan,
      SlideType.Journey,
    ]).contains(slide.type)) {
      //
      int numberOfColumns = 2;
      double columnWidth = __columnWidth;
      double columnSpacer = __columnSpacer;
      double columnMarginVertical = 10.0;
      double verticalLineIndent = __left + __cellHeaderWidth + 4.0;
      bool drawVerticalLine = true;
      bool drawHorizontalSeparator = false;
      double columnHeight =
          page!.size.height - (__top + __topContent + __symbolsSize + __bottom);
      bool justifyColumns = false;
      double cellVerticalPadding = __cellTopBottomPad;
      double minHeight = __cellMinHeight;
      bool hasAHeader = false;
      bool drawOverflowIndicator = true;
      //
      switch (slide.type) {
        case SlideType.Table:
          drawHorizontalSeparator = true;
          break;
        case SlideType.Timeline:
          justifyColumns = true;
          break;
        case SlideType.Checklist:
          columnWidth = 196.0;
          columnSpacer = 59.0;
          minHeight = 22.0;
          cellVerticalPadding = 5.0;
          verticalLineIndent = __left + 8.0;
          drawVerticalLine = false;
          drawHorizontalSeparator = true;
          break;
        case SlideType.MinimumViableProduct:
          columnWidth = 391.0;
          hasAHeader = true;
          numberOfColumns = 1;
          verticalLineIndent = __left + __mvpColumnWidth;
          break;
        case SlideType.Personas:
          minHeight = __personaMinHeight;
          drawHorizontalSeparator = false;
          drawVerticalLine = false;
          columnMarginVertical = 27.0;
          verticalLineIndent = __left + __personaTextLeft;
          break;
        case SlideType.BusinessIdeaPlan:
          drawVerticalLine = false;
          drawHorizontalSeparator = false;
          columnMarginVertical = 24.0;
          columnHeight += 28.0;
          drawOverflowIndicator = false;
          break;
        case SlideType.Journey:
          drawVerticalLine = false;
          drawHorizontalSeparator = false;
          drawOverflowIndicator = false;
          break;
        default:
          break;
      }
      //

      List<PdfTemplate> cells =
          _getCellsFrom(slide, columnWidth, minHeight, cellVerticalPadding);
      if (cells.isEmpty) return;

      int currentColumn = 0;
      PdfPage? currentPage;

      while (cells.isNotEmpty) {
        if (currentColumn == 0) {
          currentPage = (currentPage == null) ? page : addPage!();
        }
        int index = 0;
        double usedHeight = 0.0;
        PdfTemplate? header =
            (hasAHeader) ? _getHeaderFor(slide, columnWidth) : null;

        if (hasAHeader) {
          usedHeight += header!.size.height;
        }

        while (index < cells.length &&
            (usedHeight + cells[index].size.height) < columnHeight) {
          usedHeight += cells[index].size.height + columnMarginVertical;
          index += 1;
        }
        if (usedHeight > 0.0) {
          usedHeight -= columnMarginVertical;
        }
        double justifyMarginPlus =
            (index < 2) ? 0.0 : (columnHeight - usedHeight) / (index - 1);

        if (index > 0) {
          double offset = __top + __topContent;
          final lastColumn = (index == cells.length);

          final curVertLineIndent =
              verticalLineIndent + currentColumn * (columnWidth + columnSpacer);
          if (drawVerticalLine) {
            currentPage!.graphics.drawLine(
              __verticalLinePen,
              Offset(
                curVertLineIndent,
                __top + __topContent,
              ),
              Offset(
                curVertLineIndent,
                (justifyColumns && !lastColumn)
                    ? __top + __topContent + columnHeight
                    : __top + __topContent + usedHeight,
              ),
            );
          }

          if (hasAHeader) {
            currentPage!.graphics.drawPdfTemplate(
                header!,
                Offset(__left + currentColumn * (columnWidth + columnSpacer),
                    offset));
            offset += header.size.height;
          }

          PdfTemplate curTemplate = cells.removeAt(0);

          bool alternateColor = false;
          if (slide.type == SlideType.Journey) {
            _drawJourneyBubble(
              graphics: currentPage!.graphics,
              left: __left + currentColumn * (columnWidth + columnSpacer),
              top: offset,
              width: columnWidth,
              height: curTemplate.size.height + columnMarginVertical,
              alternate: alternateColor,
            );
            alternateColor = !alternateColor;
          }

          currentPage!.graphics.drawPdfTemplate(
              curTemplate,
              Offset(__left + currentColumn * (columnWidth + columnSpacer),
                  offset));
          offset += curTemplate.size.height;

          for (int i = 1; i < index; i += 1) {
            curTemplate = cells.removeAt(0);
            offset += columnMarginVertical / 2;
            if (drawHorizontalSeparator) {
              currentPage.graphics.drawLine(
                __verticalLinePen,
                Offset(__left + currentColumn * (columnWidth + columnSpacer),
                    offset),
                Offset(
                    __left +
                        columnWidth +
                        currentColumn * (columnWidth + columnSpacer),
                    offset),
              );
            }
            offset += columnMarginVertical / 2;
            if (justifyColumns && !lastColumn) {
              offset += justifyMarginPlus;
            }

            if (slide.type == SlideType.Journey) {
              _drawJourneyBubble(
                graphics: currentPage.graphics,
                left: __left + currentColumn * (columnWidth + columnSpacer),
                top: offset,
                width: columnWidth,
                height: curTemplate.size.height + columnMarginVertical,
                alternate: alternateColor,
              );
              alternateColor = !alternateColor;
            }

            currentPage.graphics.drawPdfTemplate(
                curTemplate,
                Offset(__left + currentColumn * (columnWidth + columnSpacer),
                    offset));
            offset += curTemplate.size.height;
          }

          if (drawOverflowIndicator && cells.isNotEmpty && _overflow != null) {
            currentPage.graphics.drawPdfTemplate(
              _overflow!,
              Offset(curVertLineIndent, offset),
            );
          }

          currentColumn = (currentColumn + 1) % numberOfColumns;
        }
      }
    }

    if ((const [
      SlideType.Images,
    ]).contains(slide.type)) {
      final belowImageSpace = __imageCaptionSpacing;
      final textBoxHeight = __imageCaptionHeight;

      final cellHeight = __quadraticImageSize + belowImageSpace + textBoxHeight;

      List<PdfTemplate> cells = _getCellsFrom(
          slide, __quadraticImageSize, cellHeight, belowImageSpace * 2.0);
      if (cells.isEmpty) return;

      for (int i = 0; i < cells.length; i++) {
        final placeMe = cells[i];

        final graphics = page!.graphics;

        final dbgTopOffset = 0;

        final cellHorizSpacing = __quadraticImageSize + 38.0;

        graphics.drawPdfTemplate(
          placeMe,
          Offset(__left + i * cellHorizSpacing,
              dbgTopOffset + __top + __topContent),
        );

        graphics.drawPdfTemplate(
          placeMe,
          Offset(
            __left + i * cellHorizSpacing,
            dbgTopOffset +
                __top +
                __topContent +
                cellHeight +
                __imageCaptionSpacing * 2.4,
          ),
        );
      }
      return;

      /* BELOW IS MY SCRATCHPAD */

      final imageSlide = slide as ImagesSlide;

      final height_corr = -15.0;
      final left_test = 0;
      //250.0 + 70 - height_corr;

      final fake_text = 'Image description, multiline - yes i know.';

      for (final image in imageSlide.images) {
        if (image.description?.isNotEmpty == true) {
          page?.graphics.drawString(
            image.description!,
            _oswaldLight11,
            bounds: Rect.fromLTWH(
              40.0,
              __top + __topContent,
              300,
              50,
            ),
          );
        }

        final imgData = image.imageFile?.readAsBytesSync();
        if (imgData != null) {
          final bitmap = PdfBitmap(imgData);
          final heightOnPdf = 120.0 + height_corr;
          final widthOnPdf = heightOnPdf /
              (bitmap.height.toDouble() / bitmap.width.toDouble());

          final savedGraphicsState = page?.graphics.save();

          final roundingRadius = 6.0;
          final sideLength = heightOnPdf;
          final clipPath = PdfPath()
            // ..addLine(
            //   Offset(400, __top + __topContent + roundingRadius),
            //   Offset(400, __top + __topContent + sideLength - roundingRadius),
            // )
            ..addArc(
              Rect.fromLTWH(
                left_test + 400,
                __top + __topContent + sideLength - 2 * roundingRadius,
                2 * roundingRadius,
                2 * roundingRadius,
              ),
              180,
              -90,
            )
            // ..addLine(
            //   Offset(400 + roundingRadius, __top + __topContent + sideLength),
            //   Offset(400 + sideLength - roundingRadius,
            //       __top + __topContent + sideLength),
            // )
            ..addArc(
              Rect.fromLTWH(
                left_test + 400 + sideLength - 2 * roundingRadius,
                __top + __topContent + sideLength - 2 * roundingRadius,
                2 * roundingRadius,
                2 * roundingRadius,
              ),
              90,
              -90,
            )
            // ..addLine(
            //   Offset(400 + sideLength,
            //       __top + __topContent + sideLength - roundingRadius),
            //   Offset(400 + sideLength, __top + __topContent + roundingRadius),
            // )
            ..addArc(
              Rect.fromLTWH(
                left_test + 400 + sideLength - 2 * roundingRadius,
                __top + __topContent,
                2 * roundingRadius,
                2 * roundingRadius,
              ),
              0,
              -90,
            )
            // ..addLine(
            //   Offset(400 + sideLength - roundingRadius, __top + __topContent),
            //   Offset(400 + roundingRadius, __top + __topContent),
            // )
            ..addArc(
              Rect.fromLTWH(
                left_test + 400,
                __top + __topContent,
                2 * roundingRadius,
                2 * roundingRadius,
              ),
              270,
              -90,
            )
            ..closeFigure();

          page?.graphics.setClip(
            // bounds: Rect.fromLTWH(
            //   400,
            //   __top + __topContent,
            //   heightOnPdf,
            //   heightOnPdf,
            // ),
            path: clipPath,
          );

          page?.graphics.drawImage(
            bitmap,
            Rect.fromLTWH(
              left_test + 400 - (widthOnPdf - heightOnPdf) / 2,
              __top + __topContent,
              widthOnPdf,
              heightOnPdf,
            ),
          );

          page?.graphics.restore(savedGraphicsState);

          final test_format = PdfStringFormat(
            alignment: PdfTextAlignment.center,
            lineAlignment: PdfVerticalAlignment.top,
            lineSpacing: 1.3,
          );

          final test_text =
              fake_text + ', but what if its really really really long ???';

          final size_free = _robotoRegular9.measureString(
            test_text,
            format: test_format,
          );

          print(size_free);

          final numberOfLines = 2;

          final size = _robotoRegular9.measureString(
            test_text,
            format: test_format,
            layoutArea: Size(105.0, 24.0 / numberOfLines),
          );

          print(size);

          final fraction_visible =
              (size.height / size_free.height * size.width) / size_free.width;
          print('fraction_visible = $fraction_visible');
          if (fraction_visible < 1.0) {
            var endIndex = (test_text.length * fraction_visible).floor();
            endIndex = test_text
                .substring(0, endIndex)
                .lastIndexOf(RegExp(r'\s')); // find the whitespace
            final visible_text = test_text.substring(0, endIndex);
            print('visible text = $visible_text');
          }

          // TODO make a nice ellipsising string drawing extension for the pdf drawing thing

          page?.graphics.drawString(
            test_text,
            _robotoRegular9,
            bounds: Rect.fromLTWH(
              left_test + 400,
              __top + __topContent + __quadraticImageSize + 11.0,
              105.0,
              24.0,
            ),
            format: test_format,
          );

          // page?.graphics.drawRectangle(
          //   pen: PdfPens.darkOrange,
          //   bounds: Rect.fromLTWH(
          //     400,
          //     __top + __topContent,
          //     heightOnPdf,
          //     heightOnPdf,
          //   ),
          // );

          // page?.graphics.drawArc(
          //   Rect.fromLTWH(
          //     400 + sideLength - 2 * roundingRadius,
          //     __top + __topContent + sideLength - 2 * roundingRadius,
          //     2 * roundingRadius,
          //     2 * roundingRadius,
          //   ),
          //   90,
          //   -90,
          //   pen: PdfPens.blueViolet,
          // );
        }
      }
    }
  }

  final __quadraticImageSize = 105.0; // final value
  final __rrRadius = 7.0;
  final __imageCaptionSpacing = 11.0;
  final __imageCaptionHeight = 24.0;

  PdfTemplate? _getHeaderFor(Slide slide, double maxWidth) {
    if (slide.type == SlideType.MinimumViableProduct) {
      final height = 36.0;
      final lineTop = 28.0;
      final secondColLeft = __mvpColumnWidth + __mvpSpacer;

      PdfTemplate header = PdfTemplate(maxWidth, height);
      header.graphics!.drawString(
        'MUST-HAVE',
        _oswaldMedium13,
        bounds: Rect.fromLTWH(0, 0, secondColLeft, height),
      );
      header.graphics!.drawString(
        'NICE-TO-HAVE',
        _oswaldMedium13,
        bounds:
            Rect.fromLTWH(secondColLeft, 0, maxWidth - secondColLeft, height),
      );

      header.graphics!.drawLine(
        __verticalLinePen,
        Offset(0, lineTop),
        Offset(maxWidth, lineTop),
      );

      return header;
    }
    return null;
  }

  List<PdfTemplate> _getCellsFrom(Slide slide, double maxWidth,
      double minHeight, double cellVerticalPadding) {
    final cells = <PdfTemplate>[];

    if (slide.type == SlideType.MinimumViableProduct) {
      bool alternateRow = false;
      final stringCenterVertical =
          PdfStringFormat(lineAlignment: PdfVerticalAlignment.middle);

      final musts = (slide as MinimumViableProductSlide).mustHaves.iterator;
      final nices = slide.niceToHaves.iterator;

      bool haveMust = musts.moveNext();
      bool haveNice = nices.moveNext();
      while (haveMust || haveNice) {
        PdfBrush brush = alternateRow ? __alternateRowBrush : __rowBrush;
        final must = haveMust ? musts.current : null;
        final nice = haveNice ? nices.current : null;

        final mustHeight = (must != null)
            ? _textHeight(must, _robotoRegular10!, __mvpColumnWidth)
            : 0.0;
        final niceHeight = (nice != null)
            ? _textHeight(nice, _robotoRegular10!, __mvpColumnWidth)
            : 0.0;

        final height =
            math.max(mustHeight, niceHeight) + 2 * cellVerticalPadding;

        final cell = PdfTemplate(maxWidth, height);
        cells.add(cell);

        if (must != null) {
          cell.graphics!.drawString(
            must,
            _robotoRegular10!,
            bounds: Rect.fromLTWH(0, 0, __mvpColumnWidth, height),
            brush: brush,
            format: stringCenterVertical,
          );
        }
        if (nice != null) {
          cell.graphics!.drawString(
            nice,
            _robotoRegular10!,
            bounds: Rect.fromLTWH(
                __mvpColumnWidth + __mvpSpacer, 0, __mvpColumnWidth, height),
            brush: brush,
            format: stringCenterVertical,
          );
        }

        alternateRow = !alternateRow;
        haveMust = musts.moveNext();
        haveNice = nices.moveNext();
      }
    }

    if (slide.type == SlideType.Checklist) {
      (slide as ChecklistSlide).items.forEach((checklistItem) {
        PdfBrush brush = (checklistItem.checked)
            ? __checklistCheckedBrush
            : __checklistUncheckedBrush;
        int iconCodePoint = (checklistItem.checked)
            ? PppIcons.ui_checked_box.codePoint
            : PppIcons.ui_check_box.codePoint;

        final contentWidth = maxWidth - 2 * __symbolsSize;
        final contentHeight =
            _textHeight(checklistItem.name!, _icons16, contentWidth);
        final height =
            math.max(contentHeight + 2 * cellVerticalPadding, minHeight);

        final cell = PdfTemplate(maxWidth, height);
        cells.add(cell);

        cell.graphics!.drawString(
          String.fromCharCode(iconCodePoint),
          _icons16,
          bounds: Rect.fromLTWH(0.0, 0.0, 20.0, height),
          brush: brush,
          format: PdfStringFormat(lineAlignment: PdfVerticalAlignment.middle),
        );
        cell.graphics!.drawString(
          checklistItem.name!,
          _robotoRegular10!,
          bounds: Rect.fromLTWH(30.0, 0.0, contentWidth, height),
          brush: brush,
          format: PdfStringFormat(lineAlignment: PdfVerticalAlignment.middle),
        );
      });
    }

    if (slide.type == SlideType.Personas) {
      final textWidth = maxWidth - __personaTextLeft;

      (slide as PersonasSlide).personas.forEach((persona) {
        final nameHeight =
            _textHeight(persona.name, _oswaldMedium13, textWidth);
        final storyHeight =
            _textHeight(persona.story, _robotoRegular9, textWidth);

        final nameStorySpace = 5.0; // as per spec
        final bottomMargin = 11.0; //7.0; // as per spec

        final height = math.max(
            nameHeight + nameStorySpace + storyHeight + bottomMargin,
            minHeight);

        final cell = PdfTemplate(maxWidth, height);
        cells.add(cell);

        cell.graphics!.drawEllipse(
          Rect.fromCircle(
              center: Offset(__personaAvatarSize / 2, __personaAvatarSize / 2),
              radius: __personaAvatarSize / 2),
          brush: __personaAvatarBackgroundBrush,
        );

        cell.graphics!.drawString(
          String.fromCharCode(persona.avatarCodePoint),
          _icons36,
          bounds: Rect.fromLTWH(0, 0, __personaAvatarSize, __personaAvatarSize),
          format: PdfStringFormat(
            lineAlignment: PdfVerticalAlignment.middle,
            alignment: PdfTextAlignment.center,
          ),
        );

        cell.graphics!.drawString(
          persona.name,
          _oswaldMedium13,
          bounds:
              Rect.fromLTWH(__personaTextLeft, 0, textWidth, double.infinity),
        );

        cell.graphics!.drawString(
          persona.story,
          _robotoRegular9,
          bounds: Rect.fromLTWH(__personaTextLeft, nameHeight + nameStorySpace,
              textWidth, double.infinity),
        );

        cell.graphics!.drawLine(
          __verticalLinePen,
          Offset(0, height - (__verticalLinePen.width / 2)),
          Offset(maxWidth, height - (__verticalLinePen.width / 2)),
        );
      });
    }

    if (slide.type == SlideType.Timeline || slide.type == SlideType.Table) {
      final cellContentWidth =
          maxWidth - (__cellHeaderWidth + __cellDividerWidth);

      bool alternateRow = false;

      final tableRows = (slide.type == SlideType.Timeline)
          ? (slide as TimelineSlide).tableRows
          : (slide as TableSlide).tableRows;

      tableRows.forEach((tableRow) {
        PdfBrush brush = alternateRow ? __alternateRowBrush : __rowBrush;

        final String header = tableRow.header.trim();
        final String content = tableRow.content?.trim() ?? '';

        final headerHeight =
            _textHeight(header, _robotoBold12, __cellHeaderWidth);
        final contentHeight =
            _textHeight(content, _robotoRegular10!, cellContentWidth);

        final cellHeight = math.max(
            math.max(headerHeight, contentHeight) + cellVerticalPadding * 2,
            minHeight);
        // print('cellHeight = $cellHeight');

        final cell = PdfTemplate(maxWidth, cellHeight);
        cells.add(cell);

        final headerBounds = Rect.fromLTWH(0, 0, __cellHeaderWidth, cellHeight);
        final contentLeft = (slide.type == SlideType.Timeline)
            ? (__cellHeaderWidth + __cellDividerWidth)
            : (__cellHeaderWidth + __cellDividerWidth - 10.0);
        final contentBounds =
            Rect.fromLTWH(contentLeft, 0.0, cellContentWidth, cellHeight);

        if (___debugBoxPen != null) {
          cell.graphics!
              .drawRectangle(pen: ___debugBoxPen, bounds: headerBounds);
          cell.graphics!
              .drawRectangle(pen: ___debugBoxPen, bounds: contentBounds);
        }

        cell.graphics!.drawString(
          header,
          _robotoBold12,
          format: PdfStringFormat(lineAlignment: PdfVerticalAlignment.middle),
          bounds: headerBounds,
          brush: brush,
        );

        if (slide.type == SlideType.Timeline) {
          cell.graphics!.drawEllipse(
            Rect.fromCircle(
                center: Offset(__cellHeaderWidth + 4.0, cellHeight / 2),
                radius: 4.0),
            brush: brush,
          );
        }

        cell.graphics!.drawString(
          content,
          _robotoRegular10!,
          format: PdfStringFormat(lineAlignment: PdfVerticalAlignment.middle),
          bounds: contentBounds,
          brush: brush,
        );

        if (slide.type == SlideType.Timeline) {
          alternateRow = !alternateRow;
        }
      });
    }

    if (slide.type == SlideType.BusinessIdeaPlan) {
      final questions = (slide as BusinessIdeaSlide).questions;
      final answers = slide.answers;

      final answerPdfStringFormat = PdfStringFormat(lineSpacing: 0.5);
      final _headerSpacing = 12.0;
      final _bottomSpace = 10.0;
      final _minAnswerHeight = 35.140625;

      for (int i = 0; i < questions.length; i++) {
        final a = answers[i];
        if (a?.isNotEmpty != true) {
          continue;
        }
        final q = questions[i].toUpperCase();

        final qHeight = _textHeight(q, _oswaldMedium13, maxWidth);
        final aHeight = math.max(
            _minAnswerHeight,
            _textHeight(
                  a!,
                  _robotoRegular9,
                  maxWidth,
                  format: answerPdfStringFormat,
                ) +
                2.0);
        // final _bottomLineSpace = 12.0;
        final cellHeight = qHeight + _headerSpacing + aHeight + _bottomSpace;

        final cell = PdfTemplate(maxWidth, cellHeight);
        cells.add(cell);

        final graphics = cell.graphics!;

        // graphics.drawRectangle(
        //   pen: PdfPens.green,
        //   bounds: Rect.fromLTWH(0, 0, maxWidth, cellHeight),
        // );

        graphics.drawString(
          q,
          _oswaldMedium13,
          bounds: Rect.fromLTWH(0, 0, maxWidth, qHeight),
        );

        graphics.drawString(
          a,
          _robotoRegular9,
          bounds: Rect.fromLTWH(0, qHeight + _headerSpacing, maxWidth, aHeight),
          format: answerPdfStringFormat,
        );

        cell.graphics!.drawLine(
          __verticalLinePen,
          Offset(0, cellHeight - (__verticalLinePen.width / 2)),
          Offset(maxWidth, cellHeight - (__verticalLinePen.width / 2)),
        );

        // graphics.drawLine(
        //   PdfPens.gray,
        //   Offset(0, cellHeight - _bottomSpace + _bottomLineSpace),
        //   Offset(maxWidth, cellHeight - _bottomSpace + _bottomLineSpace),
        // );
      }
    }

    if (slide.type == SlideType.Journey) {
      final tableRows = (slide as JourneySlide).tableRows;
      final insetLeft = 50.0;
      final horizontalInset = 79.0;
      final journeyTextFormat = PdfStringFormat(lineSpacing: 0.5);
      final headerPad = 16.0;
      final contentMinHeight = 35.140625;

      for (final row in tableRows) {
        final headerHeight = _textHeight(
          row.header,
          _oswaldMedium13,
          maxWidth - horizontalInset,
        );
        final contentHeight = math.max(
            contentMinHeight,
            _textHeight(
                  row.content!,
                  _robotoRegular9,
                  maxWidth - horizontalInset,
                  format: journeyTextFormat,
                ) +
                2.0);
        final cellHeight = headerPad + headerHeight + contentHeight;

        final cell = PdfTemplate(maxWidth, cellHeight);
        cells.add(cell);

        final graphics = cell.graphics!;

        graphics.drawString(row.header, _oswaldMedium13,
            bounds: Rect.fromLTWH(
              insetLeft,
              headerPad / 2,
              maxWidth - horizontalInset,
              headerHeight,
            ));

        graphics.drawString(
          row.content!,
          _robotoRegular9,
          bounds: Rect.fromLTWH(
            insetLeft,
            headerPad + headerHeight,
            maxWidth - horizontalInset,
            contentHeight,
          ),
          format: journeyTextFormat,
        );
      }
    }

    if (slide.type == SlideType.Images) {
      final roundRectPath = PdfPath()
        ..addArc(Rect.fromLTWH(0, 0, 2 * __rrRadius, 2 * __rrRadius), 270, -90)
        ..addArc(
            Rect.fromLTWH(0, __quadraticImageSize - 2 * __rrRadius,
                2 * __rrRadius, 2 * __rrRadius),
            180,
            -90)
        ..addArc(
            Rect.fromLTWH(
                __quadraticImageSize - 2 * __rrRadius,
                __quadraticImageSize - 2 * __rrRadius,
                2 * __rrRadius,
                2 * __rrRadius),
            90,
            -90)
        ..addArc(
            Rect.fromLTWH(__quadraticImageSize - 2 * __rrRadius, 0,
                2 * __rrRadius, 2 * __rrRadius),
            0,
            -90)
        ..closeFigure();

      for (final image in (slide as ImagesSlide).images) {
        final cell = PdfTemplate(maxWidth, minHeight);
        cells.add(cell);

        final graphicsState = cell.graphics!.save();

        cell.graphics!.setClip(path: roundRectPath);
        final imgData = image.imageFile!.readAsBytesSync();
        final bitmap = PdfBitmap(imgData);
        cell.graphics!.drawImage(bitmap,
            Rect.fromLTWH(0, 0, __quadraticImageSize, __quadraticImageSize));

        // cell.graphics!
        //     .drawPath(roundRectPath, brush: PdfBrushes.cornflowerBlue);

        cell.graphics!.restore(graphicsState);

        final mockImageCaption = 'Image description, multiline - yes i know.'
            ' But if that\'s not enough, I have no idea';
        final imageCaption = image.description ?? '';

        cell.graphics!.drawString(
          imageCaption,
          _robotoRegular9,
          bounds: Rect.fromLTWH(
            0,
            __quadraticImageSize + __imageCaptionSpacing,
            __quadraticImageSize,
            __imageCaptionHeight,
          ),
          format: PdfStringFormat(
            alignment: PdfTextAlignment.center,
            lineSpacing: 1.3,
          ),
        );
      }
    }

    return cells;
  }

  final PdfDocument document;

  PdfGenerator()
      : document = PdfDocument(),
        _pageHeaderSlidePageCounter = 0 {
    document.pageSettings.size = PdfPageSize.a4;
    document.pageSettings.margins.all = 0.0;
    document.pageSettings.orientation = PdfPageOrientation.landscape;
  }

  generateTestPage() {
    double _fromCm(double cm) => cm * (85.0) / 3.0;

    document.pageSettings.margins.all = 0;
    final page = document.pages.add();
    final defaultFont = PdfStandardFont(PdfFontFamily.courier, 12);

    final graphics = page.graphics;

    graphics.drawString('Test Page', defaultFont);

    graphics.drawLine(
      PdfPens.blue,
      Offset(0, graphics.clientSize.height / 2),
      Offset(graphics.clientSize.width, graphics.clientSize.height / 2),
    );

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

  // // 595 x 842 <==> 21,0 x 29,7 //
  // static double _fromCm(double cm) => (cm == null) ? null : cm * (85.0) / 3.0;
  // static double _toCm(double px) => (px == null) ? null : px * (3.0) / 85.0;

  Future<void> save(String filename) async {
    await File(filename).writeAsBytes(document.save());
  }

  Map<String, Uint8List> _fontByteCache = {};

  Future<Map<double, PdfTrueTypeFont>> _loadFont(String fontName,
      [String? directory]) async {
    final fontsDirectory = directory ?? 'google_fonts';
    final byteData =
        await rootBundle.load('assets/$fontsDirectory/$fontName.ttf');
    final bytes = byteData.buffer.asUint8List();
    _fontByteCache[fontName] = bytes;
    return _fontCache[fontName] = {};
  }

  Map<String, Map<double, PdfTrueTypeFont>> _fontCache = {};

  PdfTrueTypeFont _initFontWithSize(String name, double size) {
    final font = PdfTrueTypeFont(_fontByteCache[name]!, size);
    _fontCache[name]![size] = font;
    return font;
  }

  Future<PdfTrueTypeFont> _getFont(String name, double size,
      {String? directory}) async {
    final font = _fontCache[name] ?? await _loadFont(name, directory);
    return font[size] ?? _initFontWithSize(name, size);
  }

  late PdfFont _robotoRegular9;
  PdfFont? _robotoRegular10;
  late PdfFont _robotoBold12;
  late PdfFont _oswaldLight11;
  late PdfFont _oswaldLight20;
  late PdfFont _oswaldMedium13;
  late PdfFont _oswaldMedium21;
  late PdfFont _icons16;
  late PdfFont _icons36;

  Future<void> _setupFonts() async {
    _robotoRegular9 = await _getFont('Roboto-Regular', 9);
    _robotoRegular10 = await _getFont('Roboto-Regular', 10);
    _robotoBold12 = await _getFont('Roboto-Bold', 12);
    _oswaldMedium21 = await _getFont('Oswald-Medium', 21);
    _oswaldMedium13 = await _getFont('Oswald-Medium', 13);
    _oswaldLight11 = await _getFont('Oswald-Light', 11);
    _oswaldLight20 = await _getFont('Oswald-Light', 20);
    _icons36 = await _getFont('PppIcons', 36, directory: 'icons');
    _icons16 = await _getFont('PppIcons', __symbolsSize, directory: 'icons');
  }

  double _textHeight(
    String s,
    PdfFont font,
    double maxWidth, {
    PdfStringFormat? format,
  }) {
    final measure = font.measureString(
      s,
      layoutArea: Size(maxWidth, double.infinity),
      format: format,
    );
    return measure.height;
  }

  void _drawJourneyBubble({
    required PdfGraphics graphics,
    required double left,
    required double top,
    required double width,
    required double height,
    required bool alternate,
  }) {
    PdfBrush brush = PdfSolidBrush(
        // alternate ? PdfColor(238, 234, 228) : PdfColor(241, 240, 238));
        !alternate ? PdfColor(237, 234, 229) : PdfColor(210, 197, 183));

    final radius = 40.0;
    final padding = 2.0;
    // print('height = $height');

    final path = PdfPath()
      ..addArc(
        Rect.fromLTWH(
          left + padding / 2,
          top + padding / 2,
          2 * radius,
          2 * radius,
        ),
        -90,
        -90,
      )
      ..addArc(
        alternate
            ? Rect.fromLTWH(
                left + padding / 2,
                top + height - 2 * radius - padding / 2,
                2 * radius,
                2 * radius,
              )
            : Rect.fromLTWH(
                left + padding / 2,
                top + height - padding / 2,
                2 * radius,
                2 * radius,
              ),
        180,
        alternate ? -90 : 90,
      )
      ..addArc(
        alternate
            ? Rect.fromLTWH(
                left + width - 2 * radius - padding / 2,
                top + height - padding / 2,
                2 * radius,
                2 * radius,
              )
            : Rect.fromLTWH(
                left + width - 2 * radius - padding / 2,
                top + height - 2 * radius - padding / 2,
                2 * radius,
                2 * radius,
              ),
        alternate ? -90 : 90,
        alternate ? 90 : -90,
      )
      ..addArc(
        Rect.fromLTWH(
          left + width - 2 * radius - padding / 2,
          top + padding / 2,
          2 * radius,
          2 * radius,
        ),
        0,
        -90,
      )
      ..closeFigure();

    // graphics.drawRectangle(
    //   bounds: Rect.fromLTWH(
    //     left,
    //     top,
    //     width,
    //     height,
    //   ),
    //   brush: brush,
    // );

    graphics.drawPath(
      path,
      // pen: alternate ? PdfPens.blue : PdfPens.green,
      brush: brush,
    );
  }
}

extension ColorTranslation on Color {
  PdfColor toPdfColor() =>
      PdfColor(this.red, this.green, this.blue, this.alpha);
}
