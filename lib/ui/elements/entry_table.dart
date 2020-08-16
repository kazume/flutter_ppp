import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/chart_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/value_holder.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:provider/provider.dart';

class EntryTable extends StatefulWidget {
  final int minimumNumberOfDataColumns;
  final int maximumNumberOfDataColumns;
  final Slide slide;
  final List<String> Function() seriesNameGetter;
  final List<ChartValuesHolder> Function() valuesGetter;
  final void Function(int series, String name) seriesRenamer;

  final void Function(int series, int xIndex, double value) valueSetter;
  final void Function(int xIndex, String label) xRenamer;

  final void Function(int index) xRemover;
  final void Function(String label) xAdder;

  final void Function(int series) seriesRemover;
  final void Function(String name) seriesAdder;

  EntryTable({
    @required this.minimumNumberOfDataColumns,
    @required this.maximumNumberOfDataColumns,
    @required this.slide,
    @required this.seriesNameGetter,
    @required this.valuesGetter,
    this.seriesRenamer,
    @required this.valueSetter,
    @required this.xRenamer,
    @required this.xRemover,
    @required this.xAdder,
    @required this.seriesRemover,
    @required this.seriesAdder,
  });

  @override
  _EntryTableState createState() => _EntryTableState();
}

class _EntryTableState extends State<EntryTable> {
  Repository repository;

  final headerValueHolder = RowValueHolder();
  final rowValueHolders = List<RowValueHolder>();

  @override
  void initState() {
//    widget.chartSlide.seriesLabels.forEach(
    widget.seriesNameGetter().forEach(
          (value) => headerValueHolder.values.add(value),
        );
    headerValueHolder.addListener(() => _saveHeader());

    widget.valuesGetter().forEach((chartValue) {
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

  void _saveHeader() {
    if (widget.seriesRenamer != null) {
      headerValueHolder.values.asMap().forEach((index, name) {
        widget.seriesRenamer(index, name);
      });
      repository?.updateSlideDataOf(widget.slide);
    }
  }

  void _saveRows() {
    rowValueHolders.asMap().forEach((xIndex, rvh) {
      widget.xRenamer(xIndex, rvh.label);
      rvh.values.asMap().forEach((index, value) {
        // fuck german keyboards and their commas for decimals
        final correctedDecimalValue = value.replaceAll(',', '.');
        widget.valueSetter(
          index,
          xIndex,
          double.tryParse(correctedDecimalValue) ?? 0.0,
        );
      });
    });
    repository.updateSlideDataOf(widget.slide);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
                minimumNumberOfDataColumns: widget.minimumNumberOfDataColumns,
                maximumNumberOfDataColumns: widget.maximumNumberOfDataColumns,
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
        i <= currentNumberOfSeries && i < widget.maximumNumberOfDataColumns;
        i++) {
      children.add(
        Flexible(
          fit: FlexFit.tight,
          child: Container(),
        ),
      );
    }
    // make sure there are minimumNumberOfSeries placeholders
    while (children.length <= widget.minimumNumberOfDataColumns) {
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

  void _addEntryRow() {
    widget.xAdder('');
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
    widget.xRemover(index);
    rowValueHolders.removeAt(index);
    _saveRows();
  }

  Widget _buildColumnSeparators() {
    final currentNumberOfSeries = headerValueHolder.values.length;
    final children = List<Widget>();
    children.add(Expanded(child: Container()));
    for (int i = 0;
        i <= currentNumberOfSeries && i < widget.maximumNumberOfDataColumns;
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
    while (children.length <= widget.minimumNumberOfDataColumns) {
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
        i <= currentNumberOfSeries && i < widget.maximumNumberOfDataColumns;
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
    while (children.length <= widget.minimumNumberOfDataColumns) {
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

  void _clearSeries(int index) {
    widget.seriesRemover(index);
    headerValueHolder.removeValueAt(index);
    rowValueHolders.forEach((rvh) {
      rvh.removeValueAt(index);
    });
    setState(() {});
  }

  void _addSeries() {
    widget.seriesAdder('');
    headerValueHolder.addValue('');
    rowValueHolders.forEach((rvh) {
      rvh.addValue('');
    });
    setState(() {});
  }

  Widget _buildTableHeader() {
    return Column(
      children: [
        EntryRow(
          minimumNumberOfDataColumns: widget.minimumNumberOfDataColumns,
          maximumNumberOfDataColumns: widget.maximumNumberOfDataColumns,
          key: UniqueKey(),
          rowValueHolder: headerValueHolder,
          isHeader: true,
        ),
        Divider(
          thickness: 0.8,
          color: ColorPalette.accentColor,
        ),
      ],
    );
  }
}

class EntryRow extends StatefulWidget {
  final int minimumNumberOfDataColumns;
  final int maximumNumberOfDataColumns;
  final RowValueHolder rowValueHolder;
  final bool isHeader;
  final Key key;

  EntryRow({
    @required this.minimumNumberOfDataColumns,
    @required this.maximumNumberOfDataColumns,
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

    if (listOfWidgets.length <= widget.minimumNumberOfDataColumns) {
      // if the list of widgets is less than 3, let's fill up until we have 3
      // so we have always at least 3 columns
      while (listOfWidgets.length <= widget.minimumNumberOfDataColumns) {
        listOfWidgets.add(Expanded(child: Container()));
      }
    } else if (listOfWidgets.length <= widget.maximumNumberOfDataColumns) {
      // in other cases where we still have not reached the max number of series,
      // we add 1 column so we can let the user enter more series
      listOfWidgets.add(Expanded(child: Container()));
    }

    return listOfWidgets;
  }

  Widget _buildLabel() {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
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
