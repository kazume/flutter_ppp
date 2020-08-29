import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/funnel_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/labeled_value_lists.dart';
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
    var colorCounter = 0;

    final generatedBars = slide.steps
        .expand((v) => [
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: Text(
                  v.name,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: ColorPalette.funnelColors[colorCounter]),
                ),
              ),
              Container(
                alignment: Alignment.center,
                color: ColorPalette.funnelColors[colorCounter++],
                height: 48.0,
                width: double.infinity,
                child: Text(
                  (v.estimate > 1.0)
                      ? v.estimate.toInt().toString()
                      : '${(v.estimate * 100.0).toInt()}%',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ])
        .toList();

    final bottomValue =
        slide.steps.fold<double>(1.0, (prev, cur) => prev * cur.estimate);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: <Widget>[
          ClipPath(
            clipper: _FunnelClipper(70.0),
            child: Container(
              //color: Colors.grey[200],
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: generatedBars,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(bottomValue.toStringAsFixed(0),
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 20.0,
                )),
          ),
        ],
      ),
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
