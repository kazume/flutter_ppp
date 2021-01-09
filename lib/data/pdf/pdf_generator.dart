import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as dart_ui;
import 'dart:math' as math show max, min;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:ppp/app/ppp_icons.dart';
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
  // v2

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
  final __cellDividerWidth =
      40.0; //includes the padding left of the content //8.0;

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

  final __overflowPppIconCodePoint = PppIcons.ui_arrow.codePoint;
  final __symbolsSize = 16.0;

  final __notesAndCommentsWidth = 245.0;

  final PdfPen ___debugBoxPen = null; //PdfPens.brown;

  Future<void> printBriefing({
    int id,
    Repository repository,
    List<GlobalKey> renderKeys,
    double pixelRatio = 2.0,
  }) async {
    final briefing = await repository.getBriefing(id);
    final briefingName = '${briefing.name.toUpperCase()}';
    final slides = await repository.getAllSlidesForBriefing(id);

    await _setupFonts();

    for (int i = 0; i < slides.length; i += 1) {
      final slide = slides[i];
      final slideName = slide.name.toUpperCase();
      String lastEdit =
          'LAST EDIT ${slide.lastEdit.day.toString().padLeft(2, '0')}.${slide.lastEdit.month.toString().padLeft(2, '0')}.${slide.lastEdit.year}';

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
        RenderRepaintBoundary boundary =
            renderKeys[i].currentContext?.findRenderObject();

        dart_ui.Image image = await boundary.toImage(pixelRatio: pixelRatio);
        final imageBytes =
            (await image.toByteData(format: dart_ui.ImageByteFormat.png))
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
  String _pageHeaderBriefingName;
  String _pageHeaderSlideName;
  String _pageHeaderLastEdit;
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
          ___debugBoxPen,
          Offset(0, page.size.height - __bottom),
          Offset(page.size.width, page.size.height - __bottom));
    }
  }

  Future<void> _fillContent(
      {Slide slide, PdfPage page, PdfPage Function() addPage}) async {
    PdfPage currentPage;

    if (slide.type == SlideType.Text) {
      String text = slide.content;

      final spacing = 18.0 - _robotoRegular10.height;

      final pdfStringFormat = PdfStringFormat(
        lineSpacing: spacing,
        alignment: PdfTextAlignment.justify,
      );

      final pdfLayoutFormat = PdfLayoutFormat(
        layoutType: PdfLayoutType.onePage,
        breakType: PdfLayoutBreakType.fitColumnsToPage,
      );

      final textColHeight =
          page.size.height - (__top + __topContent + __bottom);

      while (text != null && text.isNotEmpty) {
        currentPage = (currentPage == null) ? page : addPage();

        PdfTextElement textElement = PdfTextElement(
          text: text,
          font: _robotoRegular10,
          brush: PdfSolidBrush(_textColor.toPdfColor()),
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
            brush: PdfSolidBrush(_textColor.toPdfColor()),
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
      if (slide.content != null && slide.content.isNotEmpty) {
        final notesCommentsHeadHeight = 42.0;
        final notesCommentsLeft =
            page.size.width - __right - __notesAndCommentsWidth;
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
          slide.content,
          _robotoRegular10,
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
          page.size.height - (__top + __topContent + __symbolsSize + __bottom);
      bool justifyColumns = false;
      double cellVerticalPadding = __cellTopBottomPad;
      double minHeight = __cellMinHeight;
      bool hasAHeader = false;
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
          break;
        default:
          break;
      }
      //

      List<PdfTemplate> cells =
          _getCellsFrom(slide, columnWidth, minHeight, cellVerticalPadding);
      if ((cells?.length ?? 0) == 0) return;

      int currentColumn = 0;
      PdfPage currentPage;

      while (cells.isNotEmpty) {
        if (currentColumn == 0) {
          currentPage = (currentPage == null) ? page : addPage();
        }
        int index = 0;
        double usedHeight = 0.0;
        PdfTemplate header =
            (hasAHeader) ? _getHeaderFor(slide, columnWidth) : null;

        if (hasAHeader) {
          usedHeight += header.size.height;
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
            currentPage.graphics.drawLine(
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
            currentPage.graphics.drawPdfTemplate(
                header,
                Offset(__left + currentColumn * (columnWidth + columnSpacer),
                    offset));
            offset += header.size.height;
          }

          PdfTemplate curTemplate = cells.removeAt(0);

          currentPage.graphics.drawPdfTemplate(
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
            currentPage.graphics.drawPdfTemplate(
                curTemplate,
                Offset(__left + currentColumn * (columnWidth + columnSpacer),
                    offset));
            offset += curTemplate.size.height;
          }

          if (cells.isNotEmpty && __overflowPppIconCodePoint != null) {
            currentPage.graphics.drawString(
              String.fromCharCode(__overflowPppIconCodePoint),
              _icons16,
              bounds: Rect.fromLTWH(curVertLineIndent, offset, 18, 18),
            );
          }

          currentColumn = (currentColumn + 1) % numberOfColumns;
        }
      }
    }
  }

  PdfTemplate _getHeaderFor(Slide slide, double maxWidth) {
    if (slide.type == SlideType.MinimumViableProduct) {
      final height = 36.0;
      final lineTop = 28.0;
      final secondColLeft = __mvpColumnWidth + __mvpSpacer;

      PdfTemplate header = PdfTemplate(maxWidth, height);
      header.graphics.drawString(
        'MUST-HAVE',
        _oswaldMedium13,
        bounds: Rect.fromLTWH(0, 0, secondColLeft, height),
      );
      header.graphics.drawString(
        'NICE-TO-HAVE',
        _oswaldMedium13,
        bounds:
            Rect.fromLTWH(secondColLeft, 0, maxWidth - secondColLeft, height),
      );

      header.graphics.drawLine(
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
      final nices = (slide as MinimumViableProductSlide).niceToHaves.iterator;

      bool haveMust = musts.moveNext();
      bool haveNice = nices.moveNext();
      while (haveMust || haveNice) {
        PdfBrush brush = alternateRow ? __alternateRowBrush : __rowBrush;
        final must = musts.current;
        final nice = nices.current;

        final mustHeight = (must != null)
            ? _textHeight(must, _robotoRegular10, __mvpColumnWidth)
            : 0.0;
        final niceHeight = (nice != null)
            ? _textHeight(nice, _robotoRegular10, __mvpColumnWidth)
            : 0.0;

        final height =
            math.max(mustHeight, niceHeight) + 2 * cellVerticalPadding;

        final cell = PdfTemplate(maxWidth, height);
        cells.add(cell);

        if (must != null) {
          cell.graphics.drawString(
            must,
            _robotoRegular10,
            bounds: Rect.fromLTWH(0, 0, __mvpColumnWidth, height),
            brush: brush,
            format: stringCenterVertical,
          );
        }
        if (nice != null) {
          cell.graphics.drawString(
            nice,
            _robotoRegular10,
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
            ? PppIcons.ui_ok.codePoint
            : PppIcons.ui_help.codePoint;

        final contentWidth = maxWidth - 2 * __symbolsSize;
        final contentHeight =
            _textHeight(checklistItem.name, _icons16, contentWidth);
        final height =
            math.max(contentHeight + 2 * cellVerticalPadding, minHeight);

        final cell = PdfTemplate(maxWidth, height);
        cells.add(cell);

        cell.graphics.drawString(
          String.fromCharCode(iconCodePoint),
          _icons16,
          bounds: Rect.fromLTWH(0.0, 0.0, 20.0, height),
          brush: brush,
          format: PdfStringFormat(lineAlignment: PdfVerticalAlignment.middle),
        );
        cell.graphics.drawString(
          checklistItem.name,
          _robotoRegular10,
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

        cell.graphics.drawEllipse(
          Rect.fromCircle(
              center: Offset(__personaAvatarSize / 2, __personaAvatarSize / 2),
              radius: __personaAvatarSize / 2),
          brush: __personaAvatarBackgroundBrush,
        );

        cell.graphics.drawString(
          String.fromCharCode(persona.avatarCodePoint),
          _icons36,
          bounds: Rect.fromLTWH(0, 0, __personaAvatarSize, __personaAvatarSize),
          format: PdfStringFormat(
            lineAlignment: PdfVerticalAlignment.middle,
            alignment: PdfTextAlignment.center,
          ),
        );

        cell.graphics.drawString(
          persona.name,
          _oswaldMedium13,
          bounds:
              Rect.fromLTWH(__personaTextLeft, 0, textWidth, double.infinity),
        );

        cell.graphics.drawString(
          persona.story,
          _robotoRegular9,
          bounds: Rect.fromLTWH(__personaTextLeft, nameHeight + nameStorySpace,
              textWidth, double.infinity),
        );

        cell.graphics.drawLine(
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

        final header = tableRow.header?.trim();
        final content = tableRow.content?.trim();

        final headerHeight =
            _textHeight(header, _robotoBold12, __cellHeaderWidth);
        final contentHeight =
            _textHeight(content, _robotoRegular10, cellContentWidth);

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
          cell.graphics
              .drawRectangle(pen: ___debugBoxPen, bounds: headerBounds);
          cell.graphics
              .drawRectangle(pen: ___debugBoxPen, bounds: contentBounds);
        }

        cell.graphics.drawString(
          header,
          _robotoBold12,
          format: PdfStringFormat(lineAlignment: PdfVerticalAlignment.middle),
          bounds: headerBounds,
          brush: brush,
        );

        if (slide.type == SlideType.Timeline) {
          cell.graphics.drawEllipse(
            Rect.fromCircle(
                center: Offset(__cellHeaderWidth + 4.0, cellHeight / 2),
                radius: 4.0),
            brush: brush,
          );
        }

        cell.graphics.drawString(
          content,
          _robotoRegular10,
          format: PdfStringFormat(lineAlignment: PdfVerticalAlignment.middle),
          bounds: contentBounds,
          brush: brush,
        );

        if (slide.type == SlideType.Timeline) {
          alternateRow = !alternateRow;
        }
      });
    }

    return cells;
  }

  // // old

  final PdfDocument document;

  PdfGenerator() : document = PdfDocument() {
    document.pageSettings.size = PdfPageSize.a4;
    document.pageSettings.margins.all = 0.0;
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

  final _decoLineLeft = _toCm(44);
  final _decoLineTop = _toCm(109.06);
  final _decoLineLength = _toCm(754);

  final _briefingNameTop = _toCm(45);
  final _slideNameTop = _toCm(73);
  final _lastEditRight = _toCm(44);
  final _lastEditTop = _toCm(84);
  final _textLeft = _toCm(87);

  final _textColor = Color(0xff2E2B2C);

  final _textTop = _toCm(141);

  // TEXT
  final _colHeight = _toCm(365);
  final _colWidth = _toCm(324);
  final _colSpace = _toCm(63);

  // TIMELINE
  //final _headerLeft = _textLeft;
  final _verticalLine1Left = _toCm(178);
  final _headerWidth = _toCm(87);
  final _content1Left = _toCm(209);
  final _contentWidth = _toCm(171);
  final _contentWidthTimelinePx = 171.0;
  final _headerWidthTimelinePx = 87.0;
  final _minimumRowHeightPx = 56.0;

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
  static double _fromCm(double cm) => (cm == null) ? null : cm * (85.0) / 3.0;
  static double _toCm(double px) => (px == null) ? null : px * (3.0) / 85.0;

  save(String filename) {
    //TODO [cs] change to async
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
  PdfFont _robotoRegular9;
  PdfFont _robotoRegular10;
  PdfFont _robotoRegular103;
  PdfFont _robotoBold12;
  PdfFont _oswaldMedium18;
  PdfFont _oswaldMedium14;
  PdfFont _oswaldMedium13;
  PdfFont _oswaldMedium21;
  PdfFont _oswaldLight11;
  PdfFont _oswaldLight15;
  PdfFont _oswaldLight20;
  PdfFont _icons36;
  PdfFont _icons16;
  PdfBitmap _checkedBitmap;
  PdfBitmap _uncheckedBitmap;

  Future<void> _setupFonts() async {
    _robotoThin24 = await _getFont('Roboto-Thin', 24);
    _robotoRegular9 = await _getFont('Roboto-Regular', 9);
    _robotoRegular10 = await _getFont('Roboto-Regular', 10);
    _robotoRegular103 = await _getFont('Roboto-Regular', 10.3);
    _robotoBold12 = await _getFont('Roboto-Bold', 12);
    _oswaldMedium21 = await _getFont('Oswald-Medium', 21);
    _oswaldMedium18 = await _getFont('Oswald-Medium', 18);
    _oswaldMedium14 = await _getFont('Oswald-Medium', 14);
    _oswaldMedium13 = await _getFont('Oswald-Medium', 13);
    _oswaldLight11 = await _getFont('Oswald-Light', 11);
    _oswaldLight15 = await _getFont('Oswald-Light', 15);
    _oswaldLight20 = await _getFont('Oswald-Light', 20);
    _icons36 = await _getFont('PppIcons', 36, directory: 'icons');
    _icons16 = await _getFont('PppIcons', __symbolsSize, directory: 'icons');

    _checkedBitmap = PdfBitmap(
        (await rootBundle.load('assets/icons/checked.png'))
            .buffer
            .asUint8List());

    _uncheckedBitmap = PdfBitmap(
        (await rootBundle.load('assets/icons/unchecked.png'))
            .buffer
            .asUint8List());
  }

  Future<void> printBriefing0({
    int id,
    Repository repository,
    List<GlobalKey> renderKeys,
    double pixelRatio = 2.0,
  }) async {
    final briefing = await repository.getBriefing(id);
    final briefingName = '${briefing.name.toUpperCase()}';
    final slides = await repository.getAllSlidesForBriefing(id);

    await _setupFonts();

    final double leftStart = 42;
    final double contentPositionTop = 127;

    for (int i = 0; i < slides.length; i += 1) {
      final slide = slides[i];

      final slideName = slide.name.toUpperCase();
      String lastEdit =
          'LAST EDIT ${slide.lastEdit.day.toString().padLeft(2, '0')}.${slide.lastEdit.month.toString().padLeft(2, '0')}.${slide.lastEdit.year}';

      PdfPage page = document.pages.add();
      PdfGraphics graphics = page.graphics;

      _printHeader00(page, briefingName, slideName, lastEdit);

      switch (slide.type) {
        case SlideType.Text:
          _printTextSlide(
              slide.content, page, document, briefingName, slideName, lastEdit);
          break;

        case SlideType.Chart:
        case SlideType.Donut:
        case SlideType.Funnel:
          RenderRepaintBoundary boundary =
              renderKeys[i].currentContext?.findRenderObject();

          dart_ui.Image image = await boundary.toImage(pixelRatio: pixelRatio);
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
              width: 0.5,
              color: Colors.grey,
            ),
            verticalGenPosition: _toCm(178.0) - _textLeft,
            briefingName: briefingName,
            slideName: slideName,
            lastEdit: lastEdit,
            document: document,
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
    }
  }

  void _printHeader00(
      PdfPage page, String briefingName, String slideName, String lastEdit,
      [int pageForSlide = 1]) {
    // Title
    _printStringOnto(
        page, briefingName, _oswaldMedium21, _textLeft, _briefingNameTop,
        color: __headersColor);

    // Slide Name
    _printStringOnto(
      page,
      (pageForSlide == 1) ? slideName : '$slideName /$pageForSlide',
      _oswaldLight20,
      _textLeft,
      _slideNameTop,
      color: __headersColor,
    );

    // Last Edit
    _printStringOnto(
      page,
      lastEdit,
      _oswaldLight11,
      double.nan,
      _lastEditTop,
      color: __headersColor,
      right: _lastEditRight,
    );
    // Horizontal Line
    _drawLineOnto(page, _decoLineLeft, _decoLineTop,
        _decoLineLeft + _decoLineLength, _decoLineTop,
        color: __decoLineColor, width: 0.5);
  }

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
    double width: 1.0,
  }) {
    final sep = PdfTemplate(width, maxHeight);
    final pen = PdfPen(color.toPdfColor(), width: width);
    if (type == _SeparatorType.DashedLine) {
      pen.dashPattern = [_fromCm(0.2), _fromCm(0.1)];
    }
    sep.graphics
        .drawLine(pen, Offset(width / 2, 0), Offset(width / 2, maxHeight));
    return sep;
  }

  double _textHeight(String s, PdfFont font, double maxWidth) {
    final measure =
        font.measureString(s, layoutArea: Size(maxWidth, double.infinity));
    // final numRows = (measure.width / maxWidth).ceil();
    //
    // return numRows * math.max(font.height, measure.height);
    return measure.height;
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

      bool alternate = false;

      final contentWidth = (slide.type == SlideType.Timeline)
          ? _contentWidthTimelinePx
          : 219.0; // from spec
      final headerWidth =
          (slide.type == SlideType.Timeline) ? _headerWidthTimelinePx : 80.0;

      final contentLeftFromHeaderLeft = 121.5; // from spec

      return tableRows.map((e) {
        final color = (SlideType.Table == slide.type)
            ? Colors.black
            : (alternate ? ColorPalette.alternateRowTextColor : Colors.black);
        final coloredBrush = PdfSolidBrush(color.toPdfColor());

        final padding = 18.0;

        final contentHeight =
            _textHeight(e.content, _robotoRegular10, contentWidth);
        final headerHeight = _textHeight(e.header, _robotoBold12, headerWidth);

        final totHeight = math.max(
            math.max(contentHeight, headerHeight) + padding,
            _minimumRowHeightPx);

        final t = PdfTemplate(maxWidth, totHeight);

        t.graphics.drawString(e.header, _robotoBold12,
            brush: coloredBrush,
            bounds: Rect.fromLTWH(
                0, (totHeight - headerHeight) / 2, headerWidth, headerHeight));

        t.graphics.drawString(
          e.content,
          _robotoRegular10,
          brush: coloredBrush,
          bounds: Rect.fromLTWH(contentLeftFromHeaderLeft - 0.5,
              (totHeight - contentHeight) / 2, contentWidth, contentHeight),
        );

        if (slide.type == SlideType.Timeline) {
          t.graphics.drawEllipse(
            Rect.fromCircle(
              center: Offset(91.0, totHeight / 2),
              radius: 4.0,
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
    PdfPage firstPage,
    List<PdfTemplate> Function(double) contentGen,
    PdfTemplate Function(double) separatorGen, {
    PdfTemplate Function(double) verticalGen,
    double verticalGenPosition,
    int numColumns = 2,
    double colSpacing = 0.5,
    double colWidth = 11.7,
    PdfDocument document,
    String briefingName,
    String slideName,
    String lastEdit,
  }) {
    PdfPage page = firstPage;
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

    int pageForSlide = 1;

    for (int i = 0; i < content.length; i++) {
      // print('content $i has height ${content[i].size.height}');
      // print('usedHeight = $usedHeight / available = ${_fromCm(colHeight)}');
      final c = content[i];
      final lastContent = (i == content.length - 1);
      // TODO re-think this: if last content is too large, it has to go to other col. currently solved very hacky...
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
                final verticalSeparator = verticalGen(contentHeight);
                g.drawPdfTemplate(
                  verticalSeparator,
                  Offset(
                      _fromCm(verticalGenPosition) -
                          verticalSeparator.size.width / 2,
                      0),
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
          if (currentColumn == numColumns && document != null) {
            pageForSlide += 1;
            page = document.pages.add();
            _printHeader00(
                page, briefingName, slideName, lastEdit, pageForSlide);
            currentColumn = 0;
          }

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

  void _printTextSlide(String content, PdfPage page, PdfDocument document,
      String briefingName, String slideName, String lastEdit) {
    int pageForSlide = 1;

    final spacing =
        18.0 - _robotoRegular10.measureString(content.substring(0, 3)).height;

    final pdfStringFormat = PdfStringFormat(
      lineSpacing: spacing,
      alignment: PdfTextAlignment.justify,
    );

    String remainingText = content;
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

          _printHeader00(page, briefingName, slideName, lastEdit, pageForSlide);
        }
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
