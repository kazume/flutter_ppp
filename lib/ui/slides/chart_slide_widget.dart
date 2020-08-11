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
import 'package:syncfusion_flutter_charts/charts.dart';

const maximumNumberOfSeries = 3;
const minimumNumberOfSeries = 2;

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
      title: I18n.of(context).defaultChartSlideName.toUpperCase(),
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
    return I18n.of(context).defaultChartSlideName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return 'edit hint';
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
      child: SingleChildScrollView(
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
                primaryXAxis: CategoryAxis(
                  //majorTickLines: MajorTickLines(width: 0.0),
                  majorGridLines: MajorGridLines(width: 0.0),
                ),

//                //*** below here ist the simple way of 'just' mapping
//                series: chartSlide.seriesSource
//                    .map((e) => SplineSeries(
//                          dataSource: e.dataSource,
//                          xValueMapper: e.xValueMapper,
//                          yValueMapper: e.yValueMapper,
//                        ))
//                    .toList(),

//                //*** below some values are changed per series, as we have access
//                //    to the index :-)
                series: List.generate(
                  chartSlide.seriesSource.length,
                  (i) {
                    final series = chartSlide.seriesSource[i];
                    return SplineSeries(
                      name: series.name,
                      dataSource: series.dataSource,
                      xValueMapper: series.xValueMapper,
                      yValueMapper: series.yValueMapper,
                      //dashArray: [10.0, 5.0, 2.0, 5.0],
                      markerSettings: MarkerSettings(
                        isVisible: false,
                        //height: 10.0,
                        //width: 10.0,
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
                  itemPadding: 10.0,
                  position: LegendPosition.bottom,
                  overflowMode: LegendItemOverflowMode.wrap,
                ),
                tooltipBehavior: TooltipBehavior(
                  enable: true,
                ),
              ),
            ),
            VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
            Text(
              chartSlide.content ?? I18n.of(context).defaultChartSlideContent,
              style: GoogleFonts.roboto(
                fontSize: 13.0,
                color: ColorPalette.secondaryTextColor,
                height: 2.5,
              ),
            ),
          ],
        ),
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

  final headerValueHolder = RowValueHolder();
  final rowValueHolders = List<RowValueHolder>();

  @override
  void initState() {
    nameController.text = widget.chartSlide.name.toUpperCase();
    nameFocusNode.selectAllOnFocus(nameController);
    contentController.text = widget.chartSlide.content;

    widget.chartSlide.seriesLabels.forEach(
      (value) => headerValueHolder.values.add(value),
    );
    headerValueHolder.addListener(() => _saveHeader());

    widget.chartSlide.chartValues.forEach((chartValue) {
      final values = chartValue.y
          .map((e) => e.toString())
          //.where((element) => element != 'NaN')
          .toList();
      rowValueHolders.add(
        RowValueHolder(
          label: chartValue.x,
          values: values,
        )..addListener(() => _saveRows()),
      );
    });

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
        keyboardBarColor: iosKeyboardColor,
        actions: [
          PppKeyboardAction(
            context: context,
            focusNode: contentFocusNode,
          ),
        ],
      ),
      child: SingleChildScrollView(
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
                maxLines: null,
                textInputAction: TextInputAction.done,
              ),
            ),
            VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
            _buildAddSeriesButtonRow(),
            Stack(
              children: [
                _buildColumnSeparators(),
                Column(
                  children: [
                    _buildTableHeader(),
                    _buildTableRows(),
                  ],
                ),
              ],
            ),
            VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: kHorizontalContentPadding,
              ),
              child: TextField(
                decoration: InputDecoration.collapsed(
                  hintText: I18n.of(context).defaultTextSlideContent,
                  hintStyle: GoogleFonts.roboto(
                    color: ColorPalette.editableHintColor,
                  ),
                ),
                controller: contentController,
                autocorrect: false,
                enableSuggestions: false,
                focusNode: contentFocusNode,
                maxLines: 1000,
                minLines: 5,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                style: GoogleFonts.roboto(
                  fontSize: 13.0,
                  color: ColorPalette.accentColor,
                  height: 2.5,
                ),
                onChanged: (text) => repository.updateSlideContentOf(
                  widget.chartSlide,
                  text,
                ),
              ),
            ),
            //VerticalSpacer(kDoneBarHeight + 8.0),
          ],
        ),
      ),
    );
  }

  Widget _buildAddSeriesButtonRow() {
    final currentNumberOfSeries = headerValueHolder.values.length;
    final children = List<Widget>();
    // add an empty Container above the x axis
    children.add(
      Flexible(
        fit: FlexFit.tight,
        child: Container(),
      ),
    );
    for (int i = 0;
        i <= currentNumberOfSeries && i < maximumNumberOfSeries;
        i++) {
      children.add(
        Flexible(
          fit: FlexFit.tight,
          child: Container(
            child: _buildAddSeriesIcon(i),
          ),
        ),
      );
    }
    while (children.length <= minimumNumberOfSeries) {
      children.add(
        Flexible(
          fit: FlexFit.tight,
          child: Container(),
        ),
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: children,
    );
  }

  Widget _buildAddSeriesIcon(int index) {
    if (index < headerValueHolder.values.length) {
      return IconButton(
        icon: Icon(
          PppIcons.ui_row_delete,
          color: ColorPalette.accentColor,
        ),
        onPressed: () => _clearSeries(index),
      );
    }
    if (index == headerValueHolder.values.length) {
      return IconButton(
        icon: Icon(
          PppIcons.ui_row_add,
          color: ColorPalette.accentColor,
        ),
        onPressed: () => _addSeries(),
      );
    }
    return Container();
  }

  Widget _buildTableHeader() {
    return Column(
      children: [
        EntryRow(
          key: UniqueKey(),
          rowValueHolder: headerValueHolder,
          isHeader: true,
        ),
        Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: kHorizontalContentPadding),
          child: Divider(
            thickness: 0.8,
            color: ColorPalette.accentColor,
          ),
        ),
      ],
    );
  }

  Widget _buildTableRows() {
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
        _buildAddValuesButton(),
      ],
    );
  }

  Widget _buildAddValuesButton() {
    final currentNumberOfSeries = headerValueHolder.values.length;
    final children = List<Widget>();
    // add the + button
    children.add(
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
    );
    // add placeholders for each series to achieve the correct spacing
    for (int i = 0;
        i <= currentNumberOfSeries && i < maximumNumberOfSeries;
        i++) {
      children.add(
        Flexible(
          fit: FlexFit.tight,
          child: Container(),
        ),
      );
    }
    // make sure there are minimumNumberOfSeries placeholders
    while (children.length <= minimumNumberOfSeries) {
      children.add(
        Flexible(
          fit: FlexFit.tight,
          child: Container(),
        ),
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: children,
    );
  }

  Widget _buildColumnSeparators() {
    final currentNumberOfSeries = headerValueHolder.values.length;
    final children = List<Widget>();
    children.add(Expanded(child: Container()));
    for (int i = 0;
        i <= currentNumberOfSeries && i < maximumNumberOfSeries;
        i++) {
      children.add(
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: ColorPalette.accentColor,
                  width: 0.8,
                ),
              ),
            ),
          ),
        ),
      );
    }
    // make sure there are minimumNumberOfSeries placeholders
    while (children.length <= minimumNumberOfSeries) {
      children.add(
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: ColorPalette.accentColor,
                  width: 0.8,
                ),
              ),
            ),
          ),
        ),
      );
    }
    return Positioned.fill(
      child: Row(
        children: children,
      ),
    );
  }

  void _saveHeader() {
    headerValueHolder.values.asMap().forEach((index, name) {
      widget.chartSlide.renameSeriesAt(index, name);
    });
    repository?.updateSlideDataOf(widget.chartSlide);
  }

  void _saveRows() {
    rowValueHolders.asMap().forEach((xIndex, rvh) {
      widget.chartSlide.renameXAt(xIndex, rvh.label);
      rvh.values.asMap().forEach((index, value) {
        // fuck german keyboards and their commas for decimals
        final correctedDecimalValue = value.replaceAll(',', '.');
        widget.chartSlide.setValue(
          seriesIndex: index,
          xIndex: xIndex,
          value: double.tryParse(correctedDecimalValue) ?? 0.0,
        );
      });
    });
    repository.updateSlideDataOf(widget.chartSlide);
  }

  void _addEntryRow() {
    widget.chartSlide.addX('');
    final numberOfSeries = headerValueHolder.values.length;
    final values = List<String>();
    while (values.length < numberOfSeries) {
      values.add('');
    }
    setState(() {
      rowValueHolders.add(
        RowValueHolder(
          label: '',
          values: values,
        )..addListener(() => _saveRows()),
      );
    });
  }

  void _deleteEntryRow(int index) {
    widget.chartSlide.removeXAt(index);
    rowValueHolders.removeAt(index);
    _saveRows();
  }

  void _clearSeries(int index) {
    widget.chartSlide.removeSeriesAt(index);
    headerValueHolder.removeValueAt(index);
    rowValueHolders.forEach((rvh) {
      rvh.removeValueAt(index);
    });
    setState(() {});
  }

  void _addSeries() {
    widget.chartSlide.addSeries('');
    headerValueHolder.addValue('');
    rowValueHolders.forEach((rvh) {
      rvh.addValue('');
    });
    setState(() {});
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
    return Row(
      children: _buildChildren(),
    );
  }

  @override
  void dispose() {
    labelController.dispose();
    labelFN.dispose();
    seriesControllers.forEach((controller) => controller.dispose());
    seriesFocusNodes.forEach((focusNode) => focusNode.dispose());
    super.dispose();
  }

  List<Widget> _buildChildren() {
    final listOfWidgets = List<Widget>();
    listOfWidgets.add(_buildLabel());
    widget.rowValueHolder.values.asMap().forEach((index, value) {
      listOfWidgets.add(_buildValue(index, value));
    });

    if (listOfWidgets.length <= minimumNumberOfSeries) {
      // if the list of widgets is less than 3, let's fill up until we have 3
      // so we have always at least 3 columns
      while (listOfWidgets.length <= minimumNumberOfSeries) {
        listOfWidgets.add(Expanded(child: Container()));
      }
    } else if (listOfWidgets.length <= maximumNumberOfSeries) {
      // in other cases where we still have not reached the max number of series,
      // we add 1 column so we can let the user enter more series
      listOfWidgets.add(Expanded(child: Container()));
    }

    return listOfWidgets;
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
        enableSuggestions: false,
        autocorrect: false,
        textAlign: TextAlign.center,
        controller: labelController,
        focusNode: labelFN,
        onChanged: (text) => widget.rowValueHolder.setLabel(text),
        style: GoogleFonts.roboto(
          fontSize: 14.0,
          fontWeight: widget.isHeader ? FontWeight.bold : FontWeight.normal,
          color: widget.isHeader
              ? ColorPalette.primaryTextColor
              : ColorPalette.accentColor,
        ),
      ),
    );
  }

  Widget _buildValue(int index, String value) {
    return Expanded(
      child: TextField(
        keyboardType: widget.isHeader
            ? TextInputType.text
            : TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
        decoration: InputDecoration.collapsed(
          hintText: widget.isHeader ? 'Series label' : 'x value',
          hintStyle: GoogleFonts.roboto(
            color: ColorPalette.editableHintColor,
          ),
        ),
        enableSuggestions: false,
        autocorrect: false,
        textAlign: TextAlign.center,
        controller: seriesControllers[index],
        focusNode: seriesFocusNodes[index],
        onChanged: (text) => widget.rowValueHolder.setValueAt(text, index),
        style: GoogleFonts.roboto(
          fontSize: 14.0,
          fontWeight: widget.isHeader ? FontWeight.bold : FontWeight.normal,
          color: ColorPalette.accentColor,
        ),
      ),
    );
  }
}
