import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/funnel_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/labeled_value_lists.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/elements/entry_table.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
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
    return ErrorContainer('InfoWidget for type Funnel not yet implemented');
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      title: I18n.of(context).funnelSlideDefaultName.toUpperCase(),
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
      child: _buildFunnel(context),
    );
  }

  Widget _buildFunnel(BuildContext context) {
    final textContainerHeight = 28.0;
    final barContainerHeight = 48.0;
    int nameColorCounter = 0;
    int barColorCounter = 0;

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
        Stack(
          children: [
            Column(children: names),
            ClipPath(
              clipper: _FunnelClipper(),
              child: Column(children: coloredBars),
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
            : Align(
                alignment: Alignment.center,
                child: Icon(
                  PppIcons.add_slide_conversion,
                  size: MediaQuery.of(context).size.width / 3,
                  color: ColorPalette.funnelColors[3],
                ),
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
      child: EntryTable(
        minimumNumberOfDataColumns: 1,
        maximumNumberOfDataColumns: 1,
        firstColumnFlex: 2,
        alignFirstColumnLeft: true,
        topLeftLabel: I18n.of(context).funnelEntryTableTopLeftLabel,
        slide: slide,
        initialSeriesNames: [I18n.of(context).funnelEntryTableSeriesLabel],
        initialValues: slide.steps
            .map((e) => LabeledNumberList(label: e.name, numbers: [e.estimate]))
            .toList(),
        onSetValue: (_, index, estimate) =>
            slide.setEstimateAt(index, estimate),
        onRenameX: (index, name) => slide.setNameAt(index, name),
        onRemoveX: (index) => slide.removeStepAt(index),
        onAddX: (name) => slide.addStep(name, 0.0),
        xLabelHints: _createXLabelHints(context),
        usePercentageValues: true,
        valueLabelHints: [
          I18n.of(context).funnelSlideInitialValueHint,
          I18n.of(context).funnelSlideStepValueHint,
        ],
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

class _FunnelClipper extends CustomClipper<Path> {
  final double topWidth;
  final double bottomWidth;
  final double angle;

  _FunnelClipper({
    this.bottomWidth = 70.0,
    this.angle = pi / 8,
    this.topWidth,
  });

  @override
  Path getClip(Size size) {
    final path = Path();
    double actualTopWidth = size.width;
    double actualBottomWidth = min(bottomWidth, size.width / 5);
    if (topWidth != null) {
      actualTopWidth = min(topWidth, size.width);
    } else {
      actualTopWidth =
          min(size.width, bottomWidth + 2 * size.height * tan(angle));
    }

    double topMargin = (size.width - actualTopWidth) / 2;
    double bottomMargin = (size.width - actualBottomWidth) / 2;

    path.moveTo(topMargin, 0.0);
    path.lineTo((size.width - actualBottomWidth) / 2.0, size.height);
    path.lineTo(size.width - bottomMargin, size.height);
    path.lineTo(size.width - topMargin, 0.0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
