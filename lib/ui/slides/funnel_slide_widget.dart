import 'dart:math';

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
import 'package:ppp/ui/elements/entry_table.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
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
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    return Scaffold(
      appBar: PppAppBar(),
      body: ErrorContainer('InfoWidget for type Funnel not yet implemented'),
    );
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      title: getDefaultName(context),
      iconData: PppIcons.add_slide_conversion,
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

  const FunnelSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(
      slide: slide,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: kHorizontalContentPadding,
        ),
        child: _buildFunnel(context),
      ),
    );
  }

  Widget _buildFunnel(BuildContext context) {
    final textContainerHeight = 28.0;
    final barContainerHeight = 48.0;
    int nameColorCounter = 0;
    int barColorCounter = 0;

    final initialText = Container(
      height: textContainerHeight,
      child: Align(
        alignment: Alignment.center,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 2.0),
          child: Text(
            slide.steps[0].name,
            style: GoogleFonts.oswald(
              fontWeight: FontWeight.w500,
              color: ColorPalette.funnelColors[nameColorCounter++],
            ),
          ),
        ),
      ),
    );

    final newNames = slide.steps
        .asMap()
        .map((index, funnelValue) {
          return MapEntry(
            index,
            Column(
              children: [
                Container(
                  height: index == 0 ? 0.0 : textContainerHeight,
                  child: Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 2.0),
                      child: Text(
                        funnelValue.name,
                        style: GoogleFonts.oswald(
                          fontWeight: FontWeight.w500,
                          color: ColorPalette.funnelColors[nameColorCounter++],
                        ),
                      ),
                    ),
                  ),
                ),
                VerticalSpacer(barContainerHeight),
              ],
            ),
          );
        })
        .values
        .toList();

    final names = slide.steps
        .expand((funnelValue) => [
              Container(
                height: textContainerHeight,
                child: Align(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 2.0),
                    child: Text(
                      funnelValue.name,
                      style: GoogleFonts.oswald(
                        fontWeight: FontWeight.w500,
                        color: ColorPalette.funnelColors[nameColorCounter++],
                      ),
                    ),
                  ),
                ),
              ),
              VerticalSpacer(barContainerHeight),
            ])
        .toList();

    final newColoredBars = slide.steps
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
                    (funnelValue.estimate > 1.0 || funnelValue.estimate == 0.0)
                        ? funnelValue.estimate.toString().dropDecimalsIfZero(2)
                        : '${funnelValue.estimate.toString().asPercentage()}',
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

    final coloredBars = slide.steps
        .expand((funnelValue) => [
              VerticalSpacer(textContainerHeight),
              Container(
                alignment: Alignment.center,
                color: ColorPalette.funnelColors[barColorCounter++],
                height: barContainerHeight,
                width: double.infinity,
                child: Text(
                  (funnelValue.estimate > 1.0 || funnelValue.estimate == 0.0)
                      ? funnelValue.estimate.toString().dropDecimalsIfZero(2)
                      : '${funnelValue.estimate.toString().asPercentage()}',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ])
        .toList();

    num result =
        slide.steps.fold<double>(1.0, (prev, cur) => prev * cur.estimate);
    String resultString;
    if (result.truncate() == result) {
      // show as int if 0 after the decimal
      resultString = result.toInt().toString();
    } else {
      // limit to 2 digits if a decimal
      resultString = result.toStringAsFixed(2);
    }

    return Column(
      children: [
        initialText,
        Stack(
          children: [
            Column(children: newNames),
            ClipPath(
              clipper: _FunnelClipper(),
              child: Column(children: newColoredBars),
            ),
          ],
        ),
        slide.steps?.isNotEmpty ?? false
            ? Column(
                children: [
                  VerticalSpacer(8.0),
                  Transform.rotate(
                    angle: pi / 2,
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
            : EmptyStateIconButton(),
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
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: kHorizontalContentPadding,
        ),
        child: EntryTable(
          entryTableConfig: EntryTableConfig(
            alignFirstColumnLeft: true,
            firstColumnFlex: 2,
            isFunnel: true,
          ),
          topLeftLabel: I18n.of(context).funnelEntryTableTopLeftLabel,
          slide: slide,
          initialSeriesNames: [I18n.of(context).funnelEntryTableSeriesLabel],
          initialValues: slide.steps
              .map((funnelValue) => LabeledNumberList(
                    label: funnelValue.name,
                    numbers: [funnelValue.estimate],
                  ))
              .toList(),
          onSetValue: (_, index, estimate) =>
              slide.setEstimateAt(index, estimate),
          onRenameX: (index, name) => slide.setNameAt(index, name),
          onRemoveX: (index) => slide.removeStepAt(index),
          onAddX: (name) => slide.addStep(name, 0.0),
          xLabelHints: _createXLabelHints(context),
          valueHints: [
            I18n.of(context).funnelSlideInitialValueHint,
            I18n.of(context).funnelSlideStepValueHint,
          ],
        ),
      ),
    );
  }

  List<String> _createXLabelHints(BuildContext context) {
    final list = List<String>();
    list.add(I18n.of(context).funnelSlideInitialXLabelHint);
    for (int i = 0; i < 20; i++) {
      list.add('${I18n.of(context).funnelSlideStepXLabelHint} ${i + 1}');
    }
    // add fall-back
    list.add(I18n.of(context).funnelSlideFallbackXLabelHint);
    return list;
  }
}

/// when providing topWidth, the provided angle will be ignored
class _FunnelClipper extends CustomClipper<Path> {
  final bottomCornerRadius;
  final double topWidth;
  final double bottomWidth;
  final double angle;

  _FunnelClipper({
    this.bottomWidth = 70.0,
    this.angle = pi / 8,
    this.topWidth,
    this.bottomCornerRadius = 5.0,
  });

  @override
  Path getClip(Size size) {
    final path = Path();
    double actualTopWidth = size.width;
    double actualBottomWidth = min(bottomWidth, size.width / 5);
    double actualAngle = angle;

    if (topWidth != null) {
      actualTopWidth = min(topWidth, size.width);
    } else {
      actualTopWidth =
          min(size.width, bottomWidth + 2 * size.height * tan(angle));
    }
    // recalculate angle to match with the actual top width
    actualAngle =
        atan((actualTopWidth - actualBottomWidth) / (2 * size.height));

    double topMargin = (size.width - actualTopWidth) / 2;
    double bottomMargin = (size.width - actualBottomWidth) / 2;

    // coordinates
    final topLeft = Point(topMargin, 0.0);
    final controlPointLeftBottomArc = Point(
      (size.width - actualBottomWidth) / 2.0,
      size.height,
    );
    final startOfLeftBottomArc = Point(
      controlPointLeftBottomArc.x - sin(actualAngle) * bottomCornerRadius,
      controlPointLeftBottomArc.y - cos(actualAngle) * bottomCornerRadius,
    );
    final endOfLeftBottomArc = Point(
      controlPointLeftBottomArc.x + bottomCornerRadius,
      controlPointLeftBottomArc.y,
    );
    final controlPointRightBottomArc = Point(
      size.width - bottomMargin,
      size.height,
    );
    final startOfRightBottomArc = Point(
      controlPointRightBottomArc.x - bottomCornerRadius,
      controlPointRightBottomArc.y,
    );
    final endOfRightBottomArc = Point(
      controlPointRightBottomArc.x + sin(actualAngle) * bottomCornerRadius,
      controlPointRightBottomArc.y - cos(actualAngle) * bottomCornerRadius,
    );
    final topRight = Point(size.width - topMargin, 0.0);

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
