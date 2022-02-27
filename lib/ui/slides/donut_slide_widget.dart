import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/donut_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/value_holders.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/entry_table.dart';
import 'package:ppp/ui/elements/entry_table_config.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_buttons.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class DonutSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is DonutSlide) {
      return DonutSlideEditWidget(slide);
    }
    return ErrorContainer('Slide is not of type DonutSlide');
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      sortOrder: 3,
      semanticsLabel: getDefaultName(context),
      assetPath: 'assets/svg/donut.svg',
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is DonutSlide) return DonutSlideWidget(slide);
    return ErrorContainer('Slide ist not of type DonutSlide');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).donutSlideDefaultName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).donutSlideEditHint.toLowerCase();
  }
}

class DonutSlideWidget extends StatelessWidget {
  final DonutSlide slide;
  final GlobalKey? repaintBoundaryKey;
  final GlobalKey? exportKey;

  DonutSlideWidget(
    this.slide, {
    this.repaintBoundaryKey,
    this.exportKey,
  });

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(
      slide: slide,
      showContent: slide.slices.isNotEmpty,
      spaceBetweenNameAndContent: 0.0,
      child: Padding(
        padding: const EdgeInsets.only(
          right: kHorizontalContentPadding,
        ),
        child: (repaintBoundaryKey == null)
            ? _buildChild(context)
            : RepaintBoundary(
                key: repaintBoundaryKey,
                child: _buildChild(context),
              ),
      ),
    );
  }

  Widget _buildChild(BuildContext context) {
    return slide.slices.isNotEmpty
        ? AspectRatio(
            aspectRatio: 1,
            child: SfCircularChart(
              key: exportKey,
              series: [
                DoughnutSeries(
                  animationDuration:
                      (repaintBoundaryKey != null || exportKey != null)
                          ? 0
                          : null,
                  dataLabelSettings: (repaintBoundaryKey != null /* || true */)
                      ? DataLabelSettings(
                          isVisible: true,
                          labelPosition: ChartDataLabelPosition.outside,
                          // builder: (dynamic data, dynamic point, dynamic series,
                          //     int pointIndex, int seriesIndex) {
                          //   final slice = data as DonutSlice;
                          //   final name = slice.name;
                          //   final value = slice.value;
                          //   final chartPoint = point as ChartPoint;
                          //   print(chartPoint.dataLabelPosition.name);
                          //   print(chartPoint.center);
                          //   print(chartPoint.renderPosition);
                          //   return Text(
                          //     '$name\n$value',
                          //     style:
                          //         TextStyle(fontSize: 11, color: Colors.white),
                          //   );
                          // },
                          // alignment: ChartAlignment.center,
                          // angle: 0,
                          connectorLineSettings: ConnectorLineSettings(
                            type: ConnectorType.curve,
                            width: 2.0,
                            length: '7',
                          ),
                          textStyle: TextStyle(
                              fontSize: 10), // preventing overflow ...
                        )
                      : null,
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
                position: LegendPosition.bottom,
                overflowMode: LegendItemOverflowMode.wrap,
              ),
            ),
          )
        : SizedBox(
            height: MediaQuery.of(context).size.height / 2,
            child: EmptyStateIconButton(),
          );
  }
}

class DonutSlideEditWidget extends StatelessWidget {
  final DonutSlide slide;

  DonutSlideEditWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return EditableNameAndContentFrame(
      slide: slide,
      child: EntryTable(
        slide: slide,
        entryTableConfig: const EntryTableConfig(
          firstColumnFlex: 2,
          alignFirstColumnLeft: true,
        ),
        topLeftLabel: I18n.of(context).donutEntryTableTopLeftLabel,
        initialSeriesNames: [I18n.of(context).donutEntryTableSeriesLabel],
        initialValues: slide.slices
            .map((e) => LabeledNumberList(label: e.name, numbers: [e.value]))
            .toList(),
        onSetValue: (_, index, value) =>
            slide.changeValueAt(index: index, to: value),
        onRenameX: (index, label) =>
            slide.renameSliceAt(index: index, to: label),
        onRemoveX: (index) => slide.deleteSliceAt(index: index),
        onAddX: (label) => slide.addSlice(name: label, value: 0.0),
        xLabelHints: [I18n.of(context).donutSlideXLabelHint],
        valueHints: [I18n.of(context).donutSlideValueHint],
      ),
    );
  }
}
