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
import 'package:ppp/ui/common/value_holder.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';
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
  ChartSlideEditWidgetBloc chartSlideEditWidgetBloc;
  final nameController = TextEditingController();
  final contentController = TextEditingController();
  final nameFocusNode = FocusNode();
  final contentFocusNode = FocusNode();
  final headerValueHolder = ValueHolder(initialValues: ['X']);
  final tableValueHolders = List<ValueHolder>();
  final tableValueHolder = TableValueHolder();

  @override
  void initState() {
    chartSlideEditWidgetBloc = ChartSlideEditWidgetBloc(widget.chartSlide);

    nameController.text = widget.chartSlide.name.toUpperCase();
    nameFocusNode.selectAllOnFocus(nameController);

    chartSlideEditWidgetBloc.seriesLabels.listen((list) {
      tableValueHolder.reset(
        columns: widget.chartSlide.numberOfSeries + 1,
      );
      //tableValueHolder.label = 'X axis';
      tableValueHolder.header = list;
      list.forEach((label) => headerValueHolder.setValue(label));
    });
    widget.chartSlide.chartValues.forEach((chartValue) {
      tableValueHolder.addRow([
        chartValue.xLabel,
        chartValue.y1?.toString() ?? '',
        chartValue.y2?.toString() ?? '',
      ]);
    });
    tableValueHolders.addAll(widget.chartSlide.chartValues.map(
      (e) => ValueHolder(initialValues: [
        e.xLabel,
        e.y1?.toString(),
        e.y2?.toString(),
      ])
        ..addListener(() => _saveSlideData()),
    ));
    tableValueHolder.addListener(() => _saveSlideData());
    headerValueHolder.addListener(() => _saveSlideData());
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    repository = Provider.of<Repository>(context);
    headerValueHolder.values[0] = I18n.of(context).xAxis;
    tableValueHolder.setValueAt(0, 0, I18n.of(context).xAxis);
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
    final numberOfSeries = headerValueHolder.values.length;
    final initialList = List<String>();
    for (int i = 0; i < numberOfSeries; i++) {
      initialList.add('');
    }
    setState(() {
      tableValueHolders.add(
        ValueHolder(initialValues: initialList)
          ..addListener(() => _saveSlideData()),
      );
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
      headerValueHolder.setValue('', index: index + 1);
      tableValueHolders
          .forEach((holder) => holder.setValue('', index: index + 1));
    });
  }

  void _saveSlideData() {
    for (int index = 1; index < headerValueHolder.values.length; index++) {
      widget.chartSlide.renameSeriesAt(
        index - 1,
        headerValueHolder.values[index],
      );
    }

    tableValueHolders.asMap().forEach((xIndex, holder) {
      print('saving row $xIndex');
      holder.values.asMap().forEach((seriesIndex, value) {
        switch (seriesIndex) {
          case 0:
            widget.chartSlide.renameXAt(xIndex, holder.values[0]);
            break;
          default:
            widget.chartSlide.setValue(
              seriesIndex: seriesIndex - 1,
              xIndex: xIndex,
              value: double.tryParse(value) ?? 0.0,
            );
        }
      });
    });
    repository.updateSlideDataOf(widget.chartSlide);
  }
}

class EntryRow extends StatefulWidget {
  final ValueHolder rowValueHolder;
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
  final seriesControllers = List<TextEditingController>();

  final labelFN = FocusNode();
  final seriesFocusNodes = List<FocusNode>();

  @override
  void initState() {
    super.initState();
    labelController.text = widget.rowValueHolder.values[0];
    widget.rowValueHolder.values.asMap().forEach((index, value) {
      seriesControllers.add(
        TextEditingController()..text = value,
      );
      seriesFocusNodes.add(
        FocusNode()..selectAllOnFocus(seriesControllers[index]),
      );
    });
    labelFN.selectAllOnFocus(labelController);
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: widget.rowValueHolder.values.isNotEmpty
              ? TextField(
                  enabled: !widget.isHeader,
                  decoration: InputDecoration.collapsed(
                      hintText: 'x label',
                      hintStyle: TextStyle(
                        color: ColorPalette.editableHintColor,
                      )),
                  textAlign: TextAlign.center,
                  controller: labelController,
                  focusNode: labelFN,
                  onChanged: (text) =>
                      widget.rowValueHolder.setValue(text, index: 0),
                  style: GoogleFonts.roboto(
                    fontWeight:
                        widget.isHeader ? FontWeight.bold : FontWeight.normal,
                    color: widget.isHeader
                        ? ColorPalette.primaryTextColor
                        : ColorPalette.accentColor,
                  ),
                )
              : Container(),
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
            //controller: series1Controller,
            //focusNode: series1FN,
            onChanged: (text) => widget.rowValueHolder.setValue(text, index: 1),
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
            //controller: series2Controller,
            //focusNode: series2FN,
            onChanged: (text) => widget.rowValueHolder.setValue(text, index: 2),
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
    //series1Controller.dispose();
    //series2Controller.dispose();
    super.dispose();
  }
}

class ChartSlideEditWidgetBloc {
  final _seriesLabels = BehaviorSubject<List<String>>();
  final _chartValues = BehaviorSubject<List<SimpleChartValues>>();

  ChartSlideEditWidgetBloc(ChartSlide chartSlide) {
    _seriesLabels.add(chartSlide.seriesLabels);
    _chartValues.add(chartSlide.chartValues);
  }

  ValueStream<List<String>> get seriesLabels => _seriesLabels.stream;

  ValueStream<List<SimpleChartValues>> get chartValues => _chartValues.stream;

  void dispose() {
    _seriesLabels.close();
    _chartValues.close();
  }
}
