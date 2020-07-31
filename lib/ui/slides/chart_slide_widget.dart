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

  final headerValueHolder = RowValueHolder();
  final rowValueHolders = List<RowValueHolder>();

  final tableValueHolder = TableValueHolder();

  @override
  void initState() {
    chartSlideEditWidgetBloc = ChartSlideEditWidgetBloc(widget.chartSlide);
    nameController.text = widget.chartSlide.name.toUpperCase();
    nameFocusNode.selectAllOnFocus(nameController);

    widget.chartSlide.seriesLabels.forEach(
      (value) => headerValueHolder.values.add(value),
    );
    headerValueHolder.addListener(() => _saveHeaderInfo());

    widget.chartSlide.chartValues.forEach((chartValue) {
      final values = List<String>();
      print('y1 = ${chartValue.y1}, y2 = ${chartValue.y2}');
      if (chartValue.y1.toString() != 'NaN') {
        values.add(chartValue.y1.toString());
      }
      if (chartValue.y2.toString() != 'NaN') {
        values.add(chartValue.y2.toString());
      }
      rowValueHolders.add(RowValueHolder(
        label: chartValue.xLabel,
        values: values,
      )..addListener(() {
          // TODO: save data
          print('fake save');
        }));
    });

    //chartSlideEditWidgetBloc.seriesLabels.listen((list) {
    //  print('new list with length ${list.length}');
    //  final xLabels = List<String>();
    //  widget.chartSlide.chartValues.forEach((chartValue) {
    //    xLabels.add(chartValue.xLabel);
    //  });
    //  final values = List<List<String>>();
    //  widget.chartSlide.chartValues.forEach((chartValue) {
    //    values.add([
    //      chartValue.y1?.toString() ?? '',
    //      chartValue.y2?.toString() ?? '',
    //    ]);
    //  });
    //  tableValueHolder.reset(
    //    seriesLabels: widget.chartSlide.seriesLabels,
    //    xLabels: xLabels,
    //    values: values,
    //  );
    //  //tableValueHolder.printContent();
    //});

    //tableValueHolder.addListener(() => _saveSlideData());
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    repository = Provider.of<Repository>(context);
    headerValueHolder.setLabel(I18n.of(context).xAxis, false);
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
                  child: headerValueHolder.values.length == 0
                      ? IconButton(
                          icon: Icon(
                            PppIcons.ui_row_add,
                            color: ColorPalette.accentColor,
                          ),
                          onPressed: () {},
                        )
                      : IconButton(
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
                  child: headerValueHolder.values.length <= 1
                      ? IconButton(
                          icon: Icon(
                            PppIcons.ui_row_add,
                            color: ColorPalette.accentColor,
                          ),
                          onPressed: () {},
                        )
                      : IconButton(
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
          itemCount: rowValueHolders.length,
          itemBuilder: (BuildContext context, int index) {
            return Dismissible(
              onDismissed: (_) => _deleteEntryRow(index),
              direction: DismissDirection.endToStart,
              background: PppDismissibleBackground(),
              key: UniqueKey(),
              child: EntryRow(
                rowValueHolder: rowValueHolders[index],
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

  void _saveHeaderInfo() {
    print('_saveHeaderInfo()');
    headerValueHolder.values.asMap().forEach((index, name) {
      widget.chartSlide.renameSeriesAt(index, name);
    });
    repository?.updateSlideDataOf(widget.chartSlide);
  }

  void _addEntryRow() {
    //widget.chartSlide.addX('');
    //final numberOfSeries = headerValueHolder.values.length;
    //final initialList = List<String>();
    //for (int i = 0; i < numberOfSeries; i++) {
    //  initialList.add('');
    //}
    //setState(() {
    //  tableValueHolders.add(
    //    ValueHolder(initialValues: initialList)
    //      ..addListener(() => _saveSlideData()),
    //  );
    //});
    //_saveSlideData();
  }

  void _deleteEntryRow(int index) {
    //widget.chartSlide.removeXAt(index);
    //tableValueHolder.removeRowAt(index);
    //tableValueHolders.removeAt(index);
    //_saveSlideData();
  }

  void _clearSeries(int index) {
    widget.chartSlide.removeSeriesAt(index);
    headerValueHolder.removeValueAt(index);
    setState(() {});
  }

/*void _saveSlideData() {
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
  }*/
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
  final seriesControllers = List<TextEditingController>();

  final labelFN = FocusNode();
  final seriesFocusNodes = List<FocusNode>();

  @override
  void initState() {
    super.initState();
    labelController.text = widget.rowValueHolder.label;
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
    return Row(children: _buildChildren());
  }

  @override
  void dispose() {
    labelController.dispose();
    labelFN.dispose();
    seriesControllers.forEach((controller) => controller.dispose());
    seriesFocusNodes.forEach((focusNode) => focusNode.dispose());
    super.dispose();
  }

  Widget _buildLabel() {
    return Expanded(
      child: TextField(
        enabled: !widget.isHeader,
        decoration: InputDecoration.collapsed(
          hintText: 'x label',
          hintStyle: TextStyle(
            color: ColorPalette.editableHintColor,
          ),
        ),
        textAlign: TextAlign.center,
        controller: labelController,
        focusNode: labelFN,
        onChanged: (text) => widget.rowValueHolder.setLabel(text),
        style: GoogleFonts.roboto(
          fontWeight: widget.isHeader ? FontWeight.bold : FontWeight.normal,
          color: widget.isHeader
              ? ColorPalette.primaryTextColor
              : ColorPalette.accentColor,
        ),
      ),
    );
  }

  List<Widget> _buildChildren() {
    final listOfWidgets = List<Widget>();
    listOfWidgets.add(_buildLabel());
    widget.rowValueHolder.values.asMap().forEach((index, value) {
      listOfWidgets.add(_buildValue(index, value));
    });

    while (listOfWidgets.length < 3) {
      listOfWidgets.add(Expanded(child: Container()));
    }

    return listOfWidgets;
  }

  Widget _buildValue(int index, String value) {
    return Expanded(
      child: TextField(
        decoration: InputDecoration.collapsed(
          hintText: widget.isHeader ? 'Series label' : 'x value',
          hintStyle: TextStyle(
            color: ColorPalette.editableHintColor,
          ),
        ),
        textAlign: TextAlign.center,
        controller: seriesControllers[index],
        focusNode: seriesFocusNodes[index],
        onChanged: (text) => widget.rowValueHolder.setValueAt(text, index),
        style: GoogleFonts.roboto(
          fontWeight: widget.isHeader ? FontWeight.bold : FontWeight.normal,
          color: ColorPalette.accentColor,
        ),
      ),
    );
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
