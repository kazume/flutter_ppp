import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart' show Slide;
import 'package:ppp/data/model/slides/chart_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/value_holders.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/entry_table.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/ppp_buttons.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is ChartSlide) {
      return ChartSlideEditWidget(slide);
    }
    return ErrorContainer('Slide is not of type ChartSlide');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    return Scaffold(
      appBar: PppAppBar(),
      body: ErrorContainer('InfoWidget for ChartSlide not yet implemented'),
    );
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      title: getDefaultName(context),
      iconData: PppIcons.add_slide_chart,
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is ChartSlide) return ChartSlideWidget(slide);
    return ErrorContainer('Slide is not of type ChartSlide');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).chartSlideDefaultName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).chartSlideEditHint.toLowerCase();
  }
}

class ChartSlideWidget extends StatelessWidget {
  final ChartSlide chartSlide;
  final GlobalKey? repaintBoundaryKey;

  ChartSlideWidget(this.chartSlide, {this.repaintBoundaryKey});

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(
      slide: chartSlide,
      child: Padding(
        padding: const EdgeInsets.only(
          right: kHorizontalContentPadding,
          left: kHorizontalContentPadding - 10.0,
        ),
        child: (repaintBoundaryKey == null)
            ? _buildChart(context)
            : RepaintBoundary(
                key: repaintBoundaryKey,
                child: _buildChart(context),
              ),
      ),
    );
  }

  Widget _buildChart(BuildContext context) {
    //print('chartSlide.numberOfSeries: ${chartSlide.numberOfSeries}');
    return chartSlide.numberOfSeries > 0
        ? SfCartesianChart(
            key: UniqueKey(),
            plotAreaBorderWidth: 0.0,
            primaryXAxis: CategoryAxis(
              majorTickLines: MajorTickLines(width: 1.0),
              majorGridLines: MajorGridLines(width: 0.0),
            ),
            series: List.generate(
              chartSlide.seriesSource.length,
              (i) {
                final series = chartSlide.seriesSource[i];
                return SplineSeries(
                  animationDuration: (repaintBoundaryKey != null) ? 0 : null,
                  name: series.name,
                  dataSource: series.dataSource,
                  xValueMapper: series.xValueMapper,
                  yValueMapper: series.yValueMapper,
                  //dashArray: [10.0, 5.0, 2.0, 5.0],
                  markerSettings: MarkerSettings(
                    isVisible: true,
                    height: 10.0,
                    width: 10.0,
                  ),
                  color: ColorPalette.newChartColors[i],
                  //width: (i * 2.0) + 1.0,
                  legendIconType: LegendIconType.circle,
                  //LegendIconType.values[i],
                  enableTooltip: true,
                );
              },
            ),
            legend: Legend(
              isVisible: true,
              itemPadding: 30.0,
              position: LegendPosition.bottom,
              overflowMode: LegendItemOverflowMode.wrap,
            ),
            tooltipBehavior: TooltipBehavior(
              enable: true,
            ),
          )
        : SizedBox(
            height: MediaQuery.of(context).size.height / 2,
            child: EmptyStateIconButton(),
          );
  }
}

class ChartSlideEditWidget extends StatelessWidget {
  final ChartSlide chartSlide;

  ChartSlideEditWidget(this.chartSlide);

  @override
  Widget build(BuildContext context) {
    return EditableNameAndContentFrame(
      slide: chartSlide,
      child: EntryTable(
        entryTableConfig: EntryTableConfig(
          maximumNumberOfDataColumns: 3,
          minimumNumberOfDataColumns: 2,
        ),
        slide: chartSlide,
        topLeftLabel: I18n.of(context).chartEntryTableTopLeftLabel,
        initialSeriesNames: chartSlide.seriesLabels,
        initialValues: chartSlide.chartValues
            .map((e) => LabeledNumberList(label: e.x, numbers: e.y))
            .toList(),
        onSetValue: (series, index, value) {
          chartSlide.setValue(
            seriesIndex: series,
            xIndex: index,
            value: value,
          );
        },
        onAddX: (name) => chartSlide.addX(name),
        onRenameX: (index, label) {
          chartSlide.renameXAt(index, label);
        },
        onRemoveX: (index) => chartSlide.removeXAt(index),
        onAddSeries: (name) => chartSlide.addSeries(name),
        onRenameSeries: (index, name) => chartSlide.renameSeriesAt(index, name),
        onRemoveSeries: (index) => chartSlide.removeSeriesAt(index),
        seriesLabelHint: I18n.of(context).chartSlideSeriesLabelHint,
        xLabelHints: [I18n.of(context).chartSlideXLabelHint],
        valueHints: [I18n.of(context).chartSlideValueHint],
      ),
    );
  }
}
