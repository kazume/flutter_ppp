import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/funnel_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/common/value_holders.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/entry_table_config.dart';
import 'package:ppp/ui/elements/funnel_entry_table.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_buttons.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';

class FunnelSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is FunnelSlide) {
      return FunnelSlideEditWidget(slide);
    }
    return ErrorContainer('Slide is not of type Funnel');
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      sortOrder: 8,
      semanticsLabel: getDefaultName(context),
      assetPath: 'assets/svg/conversion.svg',
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is FunnelSlide) return FunnelSlideWidget(slide);
    return ErrorContainer('slide is not of type Funnel');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).funnelSlideDefaultName;
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).funnelSlideEditHint.toLowerCase();
  }
}

class FunnelSlideWidget extends StatelessWidget {
  final FunnelSlide slide;
  final GlobalKey? repaintBoundaryKey;

  const FunnelSlideWidget(
    this.slide, {
    this.repaintBoundaryKey,
  });

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(
      showContent: slide.steps.isNotEmpty,
      slide: slide,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: kHorizontalContentPadding,
        ),
        child: (repaintBoundaryKey == null)
            ? _buildFunnel(context)
            : RepaintBoundary(
                key: repaintBoundaryKey,
                child: _buildFunnel(context),
              ),
      ),
    );
  }

  Widget _buildFunnel(BuildContext context) {
    final textContainerHeight = 34.0;
    final barContainerHeight = 48.0;
    int nameColorCounter = 0;
    int barColorCounter = 0;

    final initialName = slide.steps.isNotEmpty
        ? Container(
            height: textContainerHeight,
            child: Align(
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 2.0),
                child: Text(
                  slide.steps[0].name,
                  style: GoogleFonts.oswald(
                    fontSize: oswaldStandardFontSize,
                    fontWeight: FontWeight.w500,
                    color: ColorPalette.funnelColors[nameColorCounter++],
                  ),
                ),
              ),
            ),
          )
        : Container();

    final stepNames = slide.steps
        .asMap()
        .map((index, funnelValue) {
          return MapEntry(
            index,
            Column(
              children: [
                index != 0
                    ? Container(
                        height: textContainerHeight,
                        child: Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 2.0),
                            child: Text(
                              funnelValue.name,
                              style: GoogleFonts.oswald(
                                fontSize: oswaldStandardFontSize,
                                fontWeight: FontWeight.w500,
                                color: ColorPalette
                                    .funnelColors[nameColorCounter++],
                              ),
                            ),
                          ),
                        ),
                      )
                    : Container(),
                VerticalSpacer(barContainerHeight),
              ],
            ),
          );
        })
        .values
        .toList();

    final coloredBars = slide.steps
        .asMap()
        .map((index, funnelValue) {
          return MapEntry(
            index,
            Column(
              children: [
                VerticalSpacer(index == 0 ? 0.0 : textContainerHeight),
                Container(
                  alignment: Alignment.center,
                  color: ColorPalette.funnelColors[barColorCounter++],
                  height: barContainerHeight,
                  width: double.infinity,
                  child: Text(
                    (index == 0)
                        ? funnelValue.estimate.round().toString()
                        : '${funnelValue.estimate.toString().toPercentage()}',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        })
        .values
        .toList();

    num result =
        slide.steps.fold<double>(1.0, (prev, cur) => prev * cur.estimate);

    String resultString = result.round().toString();

    return Column(
      children: [
        initialName,
        Stack(
          children: [
            Column(children: stepNames),
            ClipPath(
              clipper: _FunnelClipper(),
              child: Column(children: coloredBars),
            ),
          ],
        ),
        slide.steps.isNotEmpty
            ? Column(
                children: [
                  VerticalSpacer(8.0),
                  Transform.rotate(
                    angle: math.pi / 2,
                    child: Icon(PppIcons.ui_arrow),
                  ),
                  VerticalSpacer(2.0),
                  Text(
                    resultString,
                    style: GoogleFonts.roboto(
                      fontSize: 20.0,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                ],
              )
            : SizedBox(
                height: MediaQuery.of(context).size.height / 2,
                child: EmptyStateIconButton(),
              ),
      ],
    );
  }
}

class FunnelSlideEditWidget extends StatelessWidget {
  final FunnelSlide slide;

  FunnelSlideEditWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return EditableNameAndContentFrame(
      slide: slide,
      child: FunnelEntryTable(
        entryTableConfig: EntryTableConfig(
          alignFirstColumnLeft: true,
          firstColumnFlex: 2,
        ),
        startingPointTitleLabel:
            I18n.of(context).funnelEntryTableStartingPointTitleLabel,
        slide: slide,
        initialValues: slide.steps
            .map((funnelValue) => LabeledNumberList(
                  label: funnelValue.name,
                  numbers: [funnelValue.estimate],
                ))
            .toList(),
        onSetValue: (_, index, estimate) {
          // TODO: make sure between 0 and 100
          // for now it's limited to be positive
          var confinedEstimate = math.max(0, estimate);
          //if (index > 0) {
          //  confinedEstimate = math.min(confinedEstimate, 1);
          //}
          final roundedEstimate = index == 0
              ? confinedEstimate.roundToDouble()
              : ((confinedEstimate * 100).roundToDouble() / 100);
          slide.setEstimateAt(index, roundedEstimate);
        },
        onRenameX: (index, name) => slide.setNameAt(index, name),
        onRemoveX: (index) => slide.removeStepAt(index),
        onAddX: (name) => slide.addStep(name, 0.0),
        xLabelHints: _createXLabelHints(context),
        valueHints: [
          I18n.of(context).funnelSlideStepsTitleHint,
          I18n.of(context).funnelSlideStepsValueHint,
        ],
        stepsTitleLabel: I18n.of(context).funnelEntryTableStepsTitleLabel,
        stepsValueLabel: I18n.of(context).funnelEntryTableStepsValueLabel,
        startingPointValueLabel:
            I18n.of(context).funnelEntryTableStartingPointValueLabel,
      ),
    );
  }

  List<String> _createXLabelHints(BuildContext context) {
    final list = List<String>.empty(growable: true);
    list.add(I18n.of(context).funnelSlideStartingPointTitleHint);
    for (int i = 0; i < 20; i++) {
      list.add('${I18n.of(context).funnelSlideStepsTitleHint} ${i + 1}');
    }
    // add fall-back
    list.add(I18n.of(context).funnelSlideStepMoreThan20TitleHint);
    return list;
  }
}

/// when providing topWidth, the provided angle will be ignored
class _FunnelClipper extends CustomClipper<Path> {
  final bottomCornerRadius;
  final double? topWidth;
  final double bottomWidth;
  final double angle;

  _FunnelClipper({
    this.bottomWidth = 70.0,
    this.angle = math.pi / 8,
    this.topWidth,
    this.bottomCornerRadius = 5.0,
  });

  @override
  Path getClip(Size size) {
    final path = Path();
    double actualTopWidth = size.width;
    double actualBottomWidth = math.min(bottomWidth, size.width / 5);
    double actualAngle = angle;

    if (topWidth != null) {
      actualTopWidth = math.min(topWidth!, size.width);
    } else {
      actualTopWidth =
          math.min(size.width, bottomWidth + 2 * size.height * math.tan(angle));
    }
    // recalculate angle to match with the actual top width
    actualAngle =
        math.atan((actualTopWidth - actualBottomWidth) / (2 * size.height));

    double topMargin = (size.width - actualTopWidth) / 2;
    double bottomMargin = (size.width - actualBottomWidth) / 2;

    // coordinates
    final topLeft = math.Point(topMargin, 0.0);
    final controlPointLeftBottomArc = math.Point(
      (size.width - actualBottomWidth) / 2.0,
      size.height,
    );
    final startOfLeftBottomArc = math.Point(
      controlPointLeftBottomArc.x - math.sin(actualAngle) * bottomCornerRadius,
      controlPointLeftBottomArc.y - math.cos(actualAngle) * bottomCornerRadius,
    );
    final endOfLeftBottomArc = math.Point(
      controlPointLeftBottomArc.x + bottomCornerRadius,
      controlPointLeftBottomArc.y,
    );
    final controlPointRightBottomArc = math.Point(
      size.width - bottomMargin,
      size.height,
    );
    final startOfRightBottomArc = math.Point(
      controlPointRightBottomArc.x - bottomCornerRadius,
      controlPointRightBottomArc.y,
    );
    final endOfRightBottomArc = math.Point(
      controlPointRightBottomArc.x + math.sin(actualAngle) * bottomCornerRadius,
      controlPointRightBottomArc.y - math.cos(actualAngle) * bottomCornerRadius,
    );
    final topRight = math.Point(size.width - topMargin, 0.0);

    path.moveTo(topLeft.x, topLeft.y);
    path.lineTo(startOfLeftBottomArc.x, startOfLeftBottomArc.y);
    path.quadraticBezierTo(
      controlPointLeftBottomArc.x,
      controlPointLeftBottomArc.y,
      endOfLeftBottomArc.x,
      endOfLeftBottomArc.y,
    );
    //path.lineTo(endOfLeftBottomArc.x, endOfLeftBottomArc.y);
    path.lineTo(startOfRightBottomArc.x, startOfRightBottomArc.y);
    path.quadraticBezierTo(
      controlPointRightBottomArc.x,
      controlPointRightBottomArc.y,
      endOfRightBottomArc.x,
      endOfRightBottomArc.y,
    );
    //path.lineTo(endOfRightBottomArc.x, endOfRightBottomArc.y);
    path.lineTo(topRight.x, topRight.y);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
