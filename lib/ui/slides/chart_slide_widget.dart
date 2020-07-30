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
  Repository repository;
  final nameController = TextEditingController();
  final contentController = TextEditingController();
  final nameFocusNode = FocusNode();
  final contentFocusNode = FocusNode();
  final headerValueHolder = RowValueHolder(
    initialValues: ['X'],
  );
  final tableValueHolders = List<RowValueHolder>();

  @override
  void initState() {
    nameController.text = widget.chartSlide.name.toUpperCase();
    nameFocusNode.selectAllOnFocus(nameController);
    // fill header info (max 2 series for the moment)
    widget.chartSlide.seriesLabels.forEach((label) {
      headerValueHolder.values.add(label);
    });
    tableValueHolders.addAll(widget.chartSlide.chartValues.map(
      (e) => RowValueHolder(initialValues: [
        e.xLabel,
        e.y1?.toString(),
        e.y2?.toString(),
      ]),
    ));
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    repository = Provider.of<Repository>(context);
    headerValueHolder.values[0] = I18n.of(context).xAxis;
  }

  @override
  Widget build(BuildContext context) {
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
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: kHorizontalContentPadding,
            ),
            child: TextField(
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
          ),
          VerticalSpacer(28.0),
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Flexible(
                fit: FlexFit.tight,
                child: Container(),
              ),
              Flexible(
                fit: FlexFit.tight,
                child: Container(
                  child: IconButton(
                    icon: Icon(
                      PppIcons.ui_row_delete,
                      color: ColorPalette.accentColor,
                    ),
                    onPressed: () => _clearSeries(0),
                  ),
                ),
              ),
              Flexible(
                fit: FlexFit.tight,
                child: Container(
                  child: IconButton(
                    icon: Icon(
                      PppIcons.ui_row_delete,
                      color: ColorPalette.accentColor,
                    ),
                    onPressed: () => _clearSeries(1),
                  ),
                ),
              ),
            ],
          ),
          _buildTableHeader(),
          _buildTableContent(),
          VerticalSpacer(24.0),
          RaisedButton(
            child: Text('SAVE'),
            onPressed: () {
              _saveSlideData();
              headerValueHolder.printContent();
              tableValueHolders.forEach((element) {
                element.printContent();
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTableHeader() {
    return EntryRow(
      key: UniqueKey(),
      rowValueHolder: headerValueHolder,
      isHeader: true,
    );
  }

  Widget _buildTableContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ColumnBuilder(
          itemCount: tableValueHolders.length,
          itemBuilder: (BuildContext context, int index) {
            return Dismissible(
              onDismissed: (_) => _deleteEntryRow(index),
              direction: DismissDirection.endToStart,
              background: PppDismissibleBackground(),
              key: UniqueKey(),
              child: EntryRow(
                rowValueHolder: tableValueHolders[index],
              ),
            );
          },
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Flexible(
              fit: FlexFit.tight,
              child: IconButton(
                icon: Icon(
                  PppIcons.ui_row_add,
                  color: ColorPalette.accentColor,
                ),
                onPressed: _addEntryRow,
              ),
            ),
            Flexible(
              fit: FlexFit.tight,
              child: Container(),
            ),
            Flexible(
              fit: FlexFit.tight,
              child: Container(),
            ),
          ],
        ),
      ],
    );
  }

  void _addEntryRow() {
    widget.chartSlide.addX('');
    setState(() {
      tableValueHolders.add(RowValueHolder(initialValues: ['', '', '']));
    });
    _saveSlideData();
  }

  void _deleteEntryRow(int index) {
    widget.chartSlide.removeXAt(index);
    tableValueHolders.removeAt(index);
    _saveSlideData();
  }

  void _clearSeries(int index) {
    setState(() {
      headerValueHolder.values[index + 1] = '';
      tableValueHolders.forEach((holder) => holder.values[index + 1] = '');
    });
    _saveSlideData();
  }

  void _saveSlideData() {
    widget.chartSlide.renameSeriesAt(0, headerValueHolder.values[1]);
    widget.chartSlide.renameSeriesAt(1, headerValueHolder.values[2]);
    tableValueHolders.asMap().forEach((index, holder) {
      print('saving row $index');
      widget.chartSlide.renameXAt(index, holder.values[0]);
      widget.chartSlide.setValue(
        seriesIndex: 0,
        xIndex: index,
        value: double.tryParse(holder.values[1]) ?? 0.0,
      );
      widget.chartSlide.setValue(
        seriesIndex: 1,
        xIndex: index,
        value: double.tryParse(holder.values[2]) ?? 0.0,
      );
    });
    repository.updateSlideDataOf(widget.chartSlide);
  }
}

class RowValueHolder {
  final List<String> values = List<String>();

  RowValueHolder({List<String> initialValues}) {
    if (initialValues != null && initialValues.isNotEmpty) {
      values.addAll(initialValues);
    }
  }

  bool isEmpty() {
    if (values == null || values.isEmpty) return true;
    bool returnValue = true;
    values.forEach((value) {
      if (value != null && value != '') {
        returnValue = false;
      }
    });
    return returnValue;
  }

  void printContent() {
    final sb = StringBuffer('RowValueHolder: ');
    values.asMap().forEach((index, value) {
      sb.write(value);
      if (index < values.length - 1) {
        sb.write(' | ');
      }
    });
    print(sb.toString());
  }
}

class EntryRow extends StatefulWidget {
  final RowValueHolder rowValueHolder;
  final bool isHeader;
  final Key key;

  EntryRow({
    @required this.rowValueHolder,
    this.key,
    this.isHeader = false,
  }) : super(key: key);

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
    labelController.text = widget.rowValueHolder.values[0];
    series1Controller.text = widget.rowValueHolder.values[1];
    series2Controller.text = widget.rowValueHolder.values[2];
    labelFN.selectAllOnFocus(labelController);
    series1FN.selectAllOnFocus(series1Controller);
    series2FN.selectAllOnFocus(series2Controller);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            enabled: !widget.isHeader,
            decoration: InputDecoration.collapsed(
                hintText: 'x label',
                hintStyle: TextStyle(
                  color: ColorPalette.editableHintColor,
                )),
            textAlign: TextAlign.center,
            controller: labelController,
            focusNode: labelFN,
            onChanged: (text) => widget.rowValueHolder.values[0] = text,
            style: GoogleFonts.roboto(
              fontWeight: widget.isHeader ? FontWeight.bold : FontWeight.normal,
              color: widget.isHeader
                  ? ColorPalette.primaryTextColor
                  : ColorPalette.accentColor,
            ),
          ),
        ),
        Expanded(
          child: TextField(
            decoration: InputDecoration.collapsed(
              hintText: widget.isHeader ? 'Series label' : 'x value',
              hintStyle: TextStyle(
                color: ColorPalette.editableHintColor,
              ),
            ),
            textAlign: TextAlign.center,
            controller: series1Controller,
            focusNode: series1FN,
            onChanged: (text) => widget.rowValueHolder.values[1] = text,
            style: GoogleFonts.roboto(
              fontWeight: widget.isHeader ? FontWeight.bold : FontWeight.normal,
              color: ColorPalette.accentColor,
            ),
          ),
        ),
        Expanded(
          child: TextField(
            decoration: InputDecoration.collapsed(
              hintText: widget.isHeader ? 'Series label' : 'x value',
              hintStyle: TextStyle(
                color: ColorPalette.editableHintColor,
              ),
            ),
            textAlign: TextAlign.center,
            controller: series2Controller,
            focusNode: series2FN,
            onChanged: (text) => widget.rowValueHolder.values[2] = text,
            style: GoogleFonts.roboto(
              fontWeight: widget.isHeader ? FontWeight.bold : FontWeight.normal,
              color: ColorPalette.accentColor,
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
