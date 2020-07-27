import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart' show Slide;
import 'package:ppp/data/model/slides/chart_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ChartSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is ChartSlide) return ChartSlideEditWidget(slide);
    return ErrorContainer('Slide is not of type ChartSlide');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    return ErrorContainer('InfoWidget for ChartSlide not yet implemented');
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback onTap) {
    return SummaryWidget(
      title: I18n.of(context).chart.toUpperCase(),
      iconData: PppIcons.add_slide_chart,
      onTap: onTap,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is ChartSlide) return ChartSlideWidget(slide);
    return ErrorContainer('Slide is not of type ChartSlide');
  }

  @override
  String getDefaultName(BuildContext context) {
    // TODO: implement getDefaultName
    throw UnimplementedError();
  }
}

class ChartSlideWidget extends StatelessWidget {
  final ChartSlide chartSlide;

  ChartSlideWidget(this.chartSlide);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        AspectRatio(
          aspectRatio: 1.5,
          child: SfCartesianChart(
            primaryXAxis: CategoryAxis(),
            series: chartSlide.series,
            tooltipBehavior: TooltipBehavior(enable: true),
          ),
        ),
        SingleChildScrollView(
          child: Text(chartSlide.content ?? ''),
        ),
      ],
    );
  }
}

class ChartSlideEditWidget extends StatefulWidget {
  final ChartSlide chartSlide;

  ChartSlideEditWidget(this.chartSlide);

  @override
  _ChartSlideEditWidgetState createState() => _ChartSlideEditWidgetState();
}

class _ChartSlideEditWidgetState extends State<ChartSlideEditWidget> {
  final headerValueHolder = RowValueHolder(
    xValueLabel: 'X-Axis',
  );
  final valueHolders = List<RowValueHolder>();

  @override
  void initState() {
    // fill header info (max 2 series)
    String firstSeriesLabel = '';
    String secondSeriesLabel = '';
    if (widget.chartSlide.seriesLabels.length > 0) {
      firstSeriesLabel = widget.chartSlide.seriesLabels[0];
    }
    if (widget.chartSlide.seriesLabels.length > 1) {
      secondSeriesLabel = widget.chartSlide.seriesLabels[1];
    }
    headerValueHolder.xValueSeries1 = firstSeriesLabel;
    headerValueHolder.xValueSeries2 = secondSeriesLabel;
    valueHolders.addAll(widget.chartSlide.chartValues.map(
      (e) => RowValueHolder(
          xValueLabel: e.xLabel,
          xValueSeries1: e.y1?.toString(),
          xValueSeries2: e.y2?.toString()),
    ));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        VerticalSpacer(12.0),
        TextField(
          decoration: null,
          textCapitalization: TextCapitalization.characters,
          autocorrect: false,
          enableSuggestions: false,
          style: GoogleFonts.oswald(
            fontSize: 22.0,
            fontWeight: FontWeight.w300,
            color: ColorPalette.accentColor,
          ),
        ),
        VerticalSpacer(12.0),
        EntryRow(
          rowValueHolder: headerValueHolder,
          isHeader: true,
        ),
        _buildEntryTable(),
        VerticalSpacer(24.0),
        RaisedButton(
          child: Text('SAVE'),
          onPressed: () {
            final slide = widget.chartSlide;
            final repo = Provider.of<Repository>(context, listen: false);

            for (int i = 0; i < valueHolders.length; i = i + 1) {
              slide.renameXAt(i, valueHolders[i].xValueLabel);
              slide.setValue(
                  seriesIndex: 0,
                  xIndex: i,
                  value: double.parse(valueHolders[i].xValueSeries1));
              slide.setValue(
                  seriesIndex: 1,
                  xIndex: i,
                  value: double.parse(valueHolders[i].xValueSeries2));
            }
            repo.updateSlideDataOf(slide);

            valueHolders.forEach((element) {
              element.printContent();
            });
          },
        )
      ],
    );
  }

  Widget _buildEntryTable() {
    return ColumnBuilder(
      itemCount: valueHolders.length,
      itemBuilder: (BuildContext context, int index) {
        return EntryRow(
          rowValueHolder: valueHolders[index],
        );
      },
    );
  }
}

class RowValueHolder {
  String xValueLabel;
  String xValueSeries1;
  String xValueSeries2;

  RowValueHolder({
    this.xValueLabel = '',
    this.xValueSeries1 = '',
    this.xValueSeries2 = '',
  });

  void printContent() {
    print('RowValueHolder: $xValueLabel | $xValueSeries1 | $xValueSeries2');
  }
}

class EntryRow extends StatefulWidget {
  final RowValueHolder rowValueHolder;
  final bool isHeader;

  EntryRow({
    @required this.rowValueHolder,
    this.isHeader = false,
  });

  @override
  _EntryRowState createState() => _EntryRowState();
}

class _EntryRowState extends State<EntryRow> {
  final labelController = TextEditingController();
  final series1Controller = TextEditingController();
  final series2Controller = TextEditingController();

  final labelFN = FocusNode();
  final series1FN = FocusNode();
  final series2FN = FocusNode();

  @override
  void initState() {
    super.initState();
    labelController.text = widget.rowValueHolder.xValueLabel;
    series1Controller.text = widget.rowValueHolder.xValueSeries1;
    series2Controller.text = widget.rowValueHolder.xValueSeries2;
    labelFN.selectAllOnFocus(labelController);
    series1FN.selectAllOnFocus(series1Controller);
    series2FN.selectAllOnFocus(series2Controller);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              enabled: !widget.isHeader,
              decoration: null,
              textAlign: TextAlign.center,
              controller: labelController,
              focusNode: labelFN,
              onChanged: (text) => widget.rowValueHolder.xValueLabel = text,
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: null,
              textAlign: TextAlign.center,
              controller: series1Controller,
              focusNode: series1FN,
              onChanged: (text) => widget.rowValueHolder.xValueSeries1 = text,
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: null,
              textAlign: TextAlign.center,
              controller: series2Controller,
              focusNode: series2FN,
              onChanged: (text) => widget.rowValueHolder.xValueSeries2 = text,
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    labelController.dispose();
    series1Controller.dispose();
    series2Controller.dispose();
    super.dispose();
  }
}

class ChartSlideEditWidgetBloc {}
