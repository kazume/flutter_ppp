import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/chart_slide.dart';
import 'package:ppp/data/model/slides/donut_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/elements/entry_table.dart';
import 'package:ppp/ui/elements/name_and_content_frame.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class DonutSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is DonutSlide) {
      return NameAndContentFrame(
        slide: slide,
        child: EntryTable(
            minimumNumberOfDataColumns: 1,
            maximumNumberOfDataColumns: 1,
            slide: slide,
            seriesNameGetter: () => ['values'],
            valuesGetter: () => slide.slices
                .map((e) => ChartValuesHolder(e.name, [e.value]))
                .toList(),
            valueSetter: (_, index, value) =>
                slide.changeValueAt(index: index, to: value),
            xRenamer: (index, label) =>
                slide.renameSliceAt(index: index, to: label),
            xRemover: (index) => slide.deleteSliceAt(index: index),
            xAdder: (label) => slide.addSlice(name: label, value: 0.0),
            seriesRemover: null,
            seriesAdder: null),
      );
    }
    return ErrorContainer('Slide is not of type DonutSlide');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    return ErrorContainer('InfoWidget for DonutSlide not yet implemented');
  }

  @override
  Widget buildSummaryWidget(BuildContext context) {
    return SummaryWidget(
      title: I18n.of(context).defaultDonutSlideName.toUpperCase(),
      iconData: PppIcons.add_slide_donut,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is DonutSlide) return DonutSlideWidget(slide);
    return ErrorContainer('Slide ist not of type DonutSlide');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).defaultDonutSlideName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return 'edit hint';
  }
}

class DonutSlideWidget extends StatelessWidget {
  final DonutSlide slide;

  DonutSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        AspectRatio(
          aspectRatio: 1.5,
          child: SfCircularChart(
            series: [
              DoughnutSeries(
                dataSource: slide.slices,
                xValueMapper: (data, _) => (data.name.length > 11)
                    ? '${data.name.substring(0, 10)}…'
                    : data.name,
                yValueMapper: (data, _) => data.value,
                pointColorMapper: (data, index) =>
                    (index < ColorPalette.chartColors.length)
                        ? ColorPalette.chartColors[index]
                        : ColorPalette.accentColor,
              ),
            ],
            tooltipBehavior: TooltipBehavior(
              enable: true,
              //format: 'point.y series.name',
            ),
            legend: Legend(
              isVisible: true,
              itemPadding: 7.0,
              position: LegendPosition.right,
              overflowMode: LegendItemOverflowMode.wrap,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: SingleChildScrollView(
            child: Text(slide.content ?? ''),
          ),
        ),
      ],
    );
  }
}
