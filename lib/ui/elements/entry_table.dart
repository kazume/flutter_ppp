import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/labeled_value_lists.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:provider/provider.dart';

class EntryTable extends StatefulWidget {
  final Slide slide;
  final String topLeftLabel;
  final String seriesLabelHint;
  final int minimumNumberOfDataColumns;
  final int maximumNumberOfDataColumns;
  final int firstColumnFlex;
  final List<String> initialSeriesNames;
  final List<LabeledNumberList> initialValues;
  final List<String> xLabelHints;
  final List<String> valueLabelHints;
  final bool alignFirstColumnLeft;
  final bool usePercentageValues;
  final void Function(int series, String name) onRenameSeries;
  final void Function(int series, int xIndex, double value) onSetValue;
  final void Function(int xIndex, String label) onRenameX;
  final void Function(int index) onRemoveX;
  final void Function(String label) onAddX;
  final void Function(int series) onRemoveSeries;
  final void Function(String name) onAddSeries;

  EntryTable({
    @required this.slide,
    @required this.topLeftLabel,
    @required this.initialSeriesNames,
    @required this.initialValues,
    @required this.onSetValue,
    @required this.onRenameX,
    @required this.onRemoveX,
    @required this.onAddX,
    @required this.xLabelHints,
    @required this.valueLabelHints,
    this.seriesLabelHint = '',
    this.alignFirstColumnLeft = false,
    this.usePercentageValues = false,
    this.minimumNumberOfDataColumns = 1,
    this.maximumNumberOfDataColumns = 1,
    this.firstColumnFlex = 1,
    this.onRemoveSeries,
    this.onAddSeries,
    this.onRenameSeries,
  });

  bool get isSeriesHeaderEditable => onRenameSeries != null;

  @override
  _EntryTableState createState() => _EntryTableState();
}

class _EntryTableState extends State<EntryTable> {
  Repository repository;
  final header = LabeledStringList();
  final rows = List<LabeledStringList>();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildAddSeriesButtons(),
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

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    repository = Provider.of<Repository>(context);
    header.label = widget.topLeftLabel;
  }

  @override
  void initState() {
    header.values = widget.initialSeriesNames;
    header.addListener(() => _saveHeader());

    widget.initialValues.forEach((labeledNumber) {
      final labeledStrings = labeledNumber.toLabeledStringList()
        ..addListener(() => _saveRows());
      rows.add(labeledStrings);
    });
    super.initState();
  }

  void _addEntryRow() {
    widget.onAddX('');
    final numberOfSeries = header.values.length;
    final values = List<String>();
    while (values.length < numberOfSeries) {
      values.add('');
    }
    setState(() {
      rows.add(
        LabeledStringList(
          label: '',
          strings: values,
        )..addListener(() => _saveRows()),
      );
    });
    // force it in the DB right away
    _saveRows();
  }

  void _addSeries() {
    widget.onAddSeries('');
    header.addValue('');
    rows.forEach((rvh) {
      rvh.addValue('');
    });
    setState(() {});
    // force it in the DB right away
    _saveHeader();
    _saveRows();
  }

  Widget _buildAddSeriesButtons() {
    if (widget.onRemoveSeries == null || widget.onAddSeries == null) {
      return VerticalSpacer(40.0);
    }
    final currentNumberOfSeries = header.values.length;
    final children = List<Widget>();
    // add an empty Container above the x axis
    children.add(
      Flexible(
        fit: FlexFit.tight,
        flex: widget.firstColumnFlex,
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
    if (index < header.values.length) {
      return IconButton(
        icon: Icon(
          PppIcons.ui_row_delete,
          color: ColorPalette.accentColor,
        ),
        onPressed: () => _clearSeries(index),
      );
    }
    if (index == header.values.length) {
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

  Widget _buildAddValuesButton() {
    final currentNumberOfSeries = header.values.length;
    final children = List<Widget>();
    // add the + button
    children.add(
      Flexible(
        fit: FlexFit.tight,
        flex: widget.firstColumnFlex,
        child: Align(
          alignment: widget.alignFirstColumnLeft
              ? Alignment.centerLeft
              : Alignment.center,
          child: IconButton(
            icon: Icon(
              PppIcons.ui_row_add,
              color: ColorPalette.accentColor,
            ),
            onPressed: _addEntryRow,
          ),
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

  Widget _buildColumnSeparators() {
    final currentNumberOfSeries = header.values.length;
    final children = List<Widget>();
    children.add(Flexible(
      flex: widget.firstColumnFlex,
      child: Container(),
    ));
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

  Widget _buildTableHeader() {
    return Column(
      children: [
        EntryRow(
          minimumNumberOfDataColumns: widget.minimumNumberOfDataColumns,
          maximumNumberOfDataColumns: widget.maximumNumberOfDataColumns,
          firstColumnFlex: widget.firstColumnFlex,
          alignFirstColumnLeft: widget.alignFirstColumnLeft,
          key: UniqueKey(),
          row: header,
          isHeader: true,
          seriesLabelHint: widget.seriesLabelHint,
          isSeriesLabelEditable: widget.isSeriesHeaderEditable,
        ),
        Divider(
          thickness: 0.8,
          color: ColorPalette.accentColor,
        ),
      ],
    );
  }

  Widget _buildTableRows() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ColumnBuilder(
          itemCount: rows.length,
          itemBuilder: (BuildContext context, int index) {
            final xLabelHint = index < widget.xLabelHints.length
                ? widget.xLabelHints[index]
                : widget.xLabelHints.last;
            final valueLabelHint = index < widget.valueLabelHints.length
                ? widget.valueLabelHints[index]
                : widget.valueLabelHints.last;
            return Dismissible(
              onDismissed: (_) => _deleteEntryRow(index),
              direction: DismissDirection.endToStart,
              background: PppDismissibleBackground(),
              key: UniqueKey(),
              child: EntryRow(
                minimumNumberOfDataColumns: widget.minimumNumberOfDataColumns,
                maximumNumberOfDataColumns: widget.maximumNumberOfDataColumns,
                firstColumnFlex: widget.firstColumnFlex,
                alignFirstColumnLeft: widget.alignFirstColumnLeft,
                usePercentageValue: index != 0 && widget.usePercentageValues,
                row: rows[index],
                xLabelHint: xLabelHint,
                valueLabelHint: valueLabelHint,
              ),
            );
          },
        ),
        _buildAddValuesButton(),
      ],
    );
  }

  void _clearSeries(int index) {
    widget.onRemoveSeries(index);
    header.removeValueAt(index);
    rows.forEach((rvh) {
      rvh.removeValueAt(index);
    });
    setState(() {});
  }

  void _deleteEntryRow(int index) {
    widget.onRemoveX(index);
    rows.removeAt(index);
    // set state to ensure remaining indexes are correct after deleting
    setState(() {});
    _saveRows();
  }

  void _saveHeader() {
    if (widget.onRenameSeries != null) {
      header.values.asMap().forEach((index, name) {
        widget.onRenameSeries(index, name);
      });
      repository?.updateSlideDataOf(widget.slide);
    }
  }

  void _saveRows() {
    rows.asMap().forEach((xIndex, rvh) {
      widget.onRenameX(xIndex, rvh.label);
      rvh.values.asMap().forEach((index, value) {
        // fuck german keyboards and their commas for decimals
        final correctedDecimalValue = value.replaceAll(',', '.');
        widget.onSetValue(
          index,
          xIndex,
          double.tryParse(correctedDecimalValue) ?? 0.0,
        );
      });
    });
    repository.updateSlideDataOf(widget.slide);
  }
}

class EntryRow extends StatefulWidget {
  final int minimumNumberOfDataColumns;
  final int maximumNumberOfDataColumns;
  final int firstColumnFlex;
  final LabeledStringList row;
  final String seriesLabelHint;
  final String xLabelHint;
  final String valueLabelHint;
  final bool isHeader;
  final bool isSeriesLabelEditable;
  final bool alignFirstColumnLeft;
  final bool usePercentageValue;
  final Key key;

  EntryRow({
    @required this.minimumNumberOfDataColumns,
    @required this.maximumNumberOfDataColumns,
    @required this.row,
    @required this.firstColumnFlex,
    @required this.alignFirstColumnLeft,
    this.seriesLabelHint = '',
    this.xLabelHint,
    this.valueLabelHint,
    this.isSeriesLabelEditable = true,
    this.key,
    this.isHeader = false,
    this.usePercentageValue = false,
  }) : super(key: key) {
    if (!this.isHeader) {
      assert(xLabelHint != null);
      assert(valueLabelHint != null);
    }
  }

  @override
  _EntryRowState createState() => _EntryRowState();
}

class _EntryRowState extends State<EntryRow> {
  final labelController = TextEditingController();
  final seriesControllers = List<TextEditingController>();
  final labelFN = FocusNode();
  final seriesFocusNodes = List<FocusNode>();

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

  @override
  void initState() {
    super.initState();
    labelController.text = widget.row.label;
    widget.row.values.asMap().forEach((index, value) {
      final seriesController = TextEditingController()..text = value;
      if (value != '') {
        if (widget.usePercentageValue && value != '') {
          seriesController.text = value.asPercentage();
        } else if (!widget.isHeader) {
          seriesController.text = value.dropDecimalsIfZero(2);
        }
      }
      seriesControllers.add(seriesController);
      final focusNode = FocusNode();
      if (widget.usePercentageValue) {
        focusNode.doOnFocus(() {
          seriesControllers[index].text =
              seriesControllers[index].text.removePercentage();
          if (focusNode.hasFocus) {
            seriesController.selection = TextSelection(
              baseOffset: 0,
              extentOffset: seriesController.text.length,
            );
          }
        });
        focusNode.doOnFocusLost(() {
          seriesControllers[index].text =
              seriesControllers[index].text.addPercentage();
        });
      } else {
        focusNode.selectAllOnFocus(seriesController);
      }
      seriesFocusNodes.add(focusNode);
    });
    labelFN.selectAllOnFocus(labelController);
  }

  List<Widget> _buildChildren() {
    final listOfWidgets = List<Widget>();
    listOfWidgets.add(_buildLabel());
    widget.row.values.asMap().forEach((index, value) {
      listOfWidgets.add(_buildValue(index, value));
    });

    if (listOfWidgets.length <= widget.minimumNumberOfDataColumns) {
      // if the list of widgets is less than minimumNumberOfDataColumns, let's
      // fill up until we have minimumNumberOfDataColumns so we have always at
      // least minimumNumberOfDataColumns columns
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
    return Flexible(
      flex: widget.firstColumnFlex,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: TextField(
          enabled: !widget.isHeader,
          decoration: InputDecoration.collapsed(
            hintText: widget.xLabelHint,
            hintStyle: TextStyle(
              color: ColorPalette.editableHintColor,
            ),
          ),
          enableSuggestions: false,
          autocorrect: false,
          textAlign:
              widget.alignFirstColumnLeft ? TextAlign.start : TextAlign.center,
          controller: labelController,
          focusNode: labelFN,
          onChanged: (text) => widget.row.label = text,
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
        enabled: widget.isSeriesLabelEditable,
        keyboardType: widget.isHeader
            ? TextInputType.text
            : TextInputType.numberWithOptions(
                decimal: true,
                signed: true,
              ),
        decoration: InputDecoration.collapsed(
          hintText:
              widget.isHeader ? widget.seriesLabelHint : widget.valueLabelHint,
          hintStyle: GoogleFonts.roboto(color: ColorPalette.editableHintColor),
        ),
        enableSuggestions: false,
        autocorrect: false,
        textAlign: TextAlign.center,
        controller: seriesControllers[index],
        focusNode: seriesFocusNodes[index],
        onChanged: (text) {
          if (!widget.isHeader) {
            if (widget.usePercentageValue) {
              text = text.fromPercentage();
            } else {
              text = text.dropDecimalsIfZero(2);
            }
          }
          widget.row.setValueAt(index, text);
        },
        style: GoogleFonts.roboto(
          fontSize: 14.0,
          fontWeight: widget.isHeader ? FontWeight.bold : FontWeight.normal,
          color: widget.isSeriesLabelEditable
              ? ColorPalette.accentColor
              : ColorPalette.primaryTextColor,
        ),
      ),
    );
  }
}
