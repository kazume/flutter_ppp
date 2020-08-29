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
      child: _myFunnel(context),
    );
  }

  Widget _myFunnel(BuildContext context) {
    final textContainerHeight = 30.0;
    final barContainerHeight = 48.0;
    int nameColorCounter = 0;
    int barColorCounter = 0;

    final names = slide.steps
        .expand((funnelValue) => [
              Container(
                height: textContainerHeight,
                child: Align(
                  alignment: Alignment.center,
                  child: Text(
                    funnelValue.name,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: ColorPalette.funnelColors[nameColorCounter++],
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
                  (funnelValue.estimate > 1.0)
                      ? funnelValue.estimate.toInt().toString()
                      : '${(funnelValue.estimate * 100.0).toInt()}%',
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
              clipper: _FunnelClipper(70.0),
              child: Column(children: coloredBars),
            ),
          ],
        ),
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
        topLeftLabel: I18n.of(context).funnelEntryTableTopLeftLabel,
        slide: slide,
        initialSeriesNames: [I18n.of(context).funnelEntryTableSeriesLabel],
        initialValues: slide.steps
            .map((e) => LabeledNumberList(label: e.name, numbers: [e.estimate]))
            .toList(),
        isSeriesHeaderEditable: false,
        onSetValue: (_, index, estimate) =>
            slide.setEstimateAt(index, estimate),
        onRenameX: (index, name) => slide.setNameAt(index, name),
        onRemoveX: (index) => slide.removeStepAt(index),
        onAddX: (name) => slide.addStep(name, 0.0),
      ),
    );
  }
}

class _FunnelClipper extends CustomClipper<Path> {
  final double bottomWidth;

  _FunnelClipper(this.bottomWidth);

  @override
  Path getClip(Size size) {
    var path = Path();

    path.lineTo((size.width - bottomWidth) / 2.0, size.height);
    path.lineTo(size.width - (size.width - bottomWidth) / 2.0, size.height);
    path.lineTo(size.width, 0.0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
