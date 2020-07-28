import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart' show Slide;
import 'package:ppp/data/model/slides/chart_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/ppp_keyboard_action.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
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
    return I18n.of(context).defaultChartSlideName;
  }
}

class ChartSlideWidget extends StatelessWidget {
  final ChartSlide chartSlide;

  ChartSlideWidget(this.chartSlide);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: kHorizontalContentPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            chartSlide.name?.toUpperCase() ?? 'unexpected',
            style: GoogleFonts.oswald(
              fontSize: 22.0,
              fontWeight: FontWeight.w300,
              color: ColorPalette.primaryTextColor,
            ),
          ),
          VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
          AspectRatio(
            aspectRatio: 1.5,
            child: SfCartesianChart(
              primaryXAxis: CategoryAxis(),
              series: chartSlide.series,
              tooltipBehavior: TooltipBehavior(
                enable: true,
              ),
            ),
          ),
          SingleChildScrollView(
            child: Text(chartSlide.content ??
                I18n.of(context).defaultChartSlideContent),
          ),
        ],
      ),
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
  final nameController = TextEditingController();
  final contentController = TextEditingController();
  final nameFocusNode = FocusNode();
  final contentFocusNode = FocusNode();
  final headerValueHolder = RowValueHolder(
    firstValue: 'X',
  );
  final valueHolders = List<RowValueHolder>();

  @override
  void initState() {
    nameController.text = widget.chartSlide.name.toUpperCase();
    nameFocusNode.selectAllOnFocus(nameController);
    // fill header info (max 2 series)
    String firstSeriesLabel = '';
    String secondSeriesLabel = '';
    if (widget.chartSlide.seriesLabels.length > 0) {
      firstSeriesLabel = widget.chartSlide.seriesLabels[0];
    }
    if (widget.chartSlide.seriesLabels.length > 1) {
      secondSeriesLabel = widget.chartSlide.seriesLabels[1];
    }
    headerValueHolder.secondValue = firstSeriesLabel;
    headerValueHolder.thirdValue = secondSeriesLabel;
    valueHolders.addAll(widget.chartSlide.chartValues.map(
      (e) => RowValueHolder(
          firstValue: e.xLabel,
          secondValue: e.y1?.toString(),
          thirdValue: e.y2?.toString()),
    ));
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    headerValueHolder.firstValue = I18n.of(context).xAxis;
  }

  @override
  Widget build(BuildContext context) {
    final repository = Provider.of<Repository>(context);
    return KeyboardActions(
      config: KeyboardActionsConfig(
        keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
        actions: [
          PppKeyboardAction(focusNode: nameFocusNode),
          PppKeyboardAction(focusNode: contentFocusNode),
        ],
      ),
      child: Column(
        children: [
          TextField(
            textCapitalization: TextCapitalization.characters,
            decoration: null,
            controller: nameController,
            focusNode: nameFocusNode,
            autocorrect: false,
            enableSuggestions: false,
            style: GoogleFonts.oswald(
              fontSize: 22.0,
              fontWeight: FontWeight.w300,
              color: ColorPalette.accentColor,
            ),
            onChanged: (newText) => repository.renameSlide(
              widget.chartSlide,
              newText,
            ),
          ),
          VerticalSpacer(28.0),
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
                slide.renameXAt(i, valueHolders[i].firstValue);
                slide.setValue(
                    seriesIndex: 0,
                    xIndex: i,
                    value: double.parse(valueHolders[i].secondValue));
                slide.setValue(
                    seriesIndex: 1,
                    xIndex: i,
                    value: double.parse(valueHolders[i].thirdValue));
              }
              repo.updateSlideDataOf(slide);

              valueHolders.forEach((element) {
                element.printContent();
              });
            },
          )
        ],
      ),
    );
  }

  Widget _buildEntryTable() {
    return ColumnBuilder(
      itemCount: valueHolders.length,
      itemBuilder: (BuildContext context, int index) {
        return Dismissible(
          direction: DismissDirection.endToStart,
          background: PppDismissibleBackground(),
          key: UniqueKey(),
          child: EntryRow(
            rowValueHolder: valueHolders[index],
          ),
        );
      },
    );
  }
}

class RowValueHolder {
  String firstValue;
  String secondValue;
  String thirdValue;

  RowValueHolder({
    this.firstValue = '',
    this.secondValue = '',
    this.thirdValue = '',
  });

  void printContent() {
    print('RowValueHolder: $firstValue | $secondValue | $thirdValue');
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
    labelController.text = widget.rowValueHolder.firstValue;
    series1Controller.text = widget.rowValueHolder.secondValue;
    series2Controller.text = widget.rowValueHolder.thirdValue;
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
              onChanged: (text) => widget.rowValueHolder.firstValue = text,
              style: GoogleFonts.roboto(
                fontWeight:
                    widget.isHeader ? FontWeight.bold : FontWeight.normal,
                color: widget.isHeader
                    ? ColorPalette.primaryTextColor
                    : ColorPalette.accentColor,
              ),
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
              onChanged: (text) => widget.rowValueHolder.secondValue = text,
              style: GoogleFonts.roboto(
                fontWeight:
                    widget.isHeader ? FontWeight.bold : FontWeight.normal,
                color: ColorPalette.accentColor,
              ),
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
              onChanged: (text) => widget.rowValueHolder.thirdValue = text,
              style: GoogleFonts.roboto(
                fontWeight:
                    widget.isHeader ? FontWeight.bold : FontWeight.normal,
                color: ColorPalette.accentColor,
              ),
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
