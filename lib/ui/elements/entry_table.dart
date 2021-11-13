import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/common/value_holders.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:provider/provider.dart';

class EntryTable extends StatefulWidget {
  final Slide slide;
  final String topLeftLabel;
  final String seriesLabelHint;
  final List<String> initialSeriesNames;
  final List<LabeledNumberList> initialValues;
  final List<String> xLabelHints;
  final List<String> valueHints;
  final void Function(int series, String name)? onRenameSeries;
  final void Function(int series, int xIndex, double value) onSetValue;
  final void Function(int xIndex, String label) onRenameX;
  final void Function(int index) onRemoveX;
  final void Function(String label) onAddX;
  final void Function(int series)? onRemoveSeries;
  final void Function(String name)? onAddSeries;
  final EntryTableConfig entryTableConfig;

  EntryTable({
    required this.slide,
    required this.topLeftLabel,
    required this.initialSeriesNames,
    required this.initialValues,
    required this.onSetValue,
    required this.onRenameX,
    required this.onRemoveX,
    required this.onAddX,
    required this.xLabelHints,
    required this.valueHints,
    required this.entryTableConfig,
    this.seriesLabelHint = '',
    this.onRemoveSeries,
    this.onAddSeries,
    this.onRenameSeries,
  });

  bool get isSeriesHeaderEditable => onRenameSeries != null;

  bool get isNumberOfSeriesEditable {
    assert((onAddSeries == null) == (onRemoveSeries == null));
    return onAddSeries != null;
  }

  @override
  _EntryTableState createState() => _EntryTableState();
}

class _EntryTableState extends State<EntryTable> {
  late final Repository _repository;
  late final LabeledStringList _header;
  final _rows = <LabeledStringList>[];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        widget.isNumberOfSeriesEditable
            ? _buildAddSeriesButtons()
            : Container(),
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
    // TODO: check if needs to be in changeDependencies
    _repository = Provider.of<Repository>(context);
  }

  @override
  void initState() {
    super.initState();
    print('init state:');
    print('initial series names = ${widget.initialSeriesNames}');
    _header = LabeledStringList(
      label: widget.topLeftLabel,
      strings: List.from(widget.initialSeriesNames), // copy!
    );
    _header.addListener(_headerListener);
    _rows.addAll(widget.initialValues.map((labeledNumberList) {
      return labeledNumberList.toLabeledStringList()
        ..addListener(() => _saveRows());
    }));
  }

  void _headerListener() {
    _saveHeader();
  }

  Widget _buildAddSeriesButtons() {
    if (widget.onRemoveSeries == null || widget.onAddSeries == null) {
      return VerticalSpacer(40.0);
    }
    final currentNumberOfSeries = _header.values.length;

    print('current number of series = $currentNumberOfSeries');
    final List<Widget> children = [];
    // add an empty Container above the x axis
    children.add(
      Flexible(
        fit: FlexFit.tight,
        flex: widget.entryTableConfig.firstColumnFlex,
        child: Container(),
      ),
    );
    for (int i = 0;
        i <= currentNumberOfSeries &&
            i < widget.entryTableConfig.maximumNumberOfDataColumns;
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
    while (
        children.length <= widget.entryTableConfig.minimumNumberOfDataColumns) {
      children.add(
        Flexible(
          fit: FlexFit.tight,
          child: Container(),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: kHorizontalContentPadding,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: children,
      ),
    );
  }

  Widget _buildAddSeriesIcon(int index) {
    print('building icon for index $index');
    if (index < _header.values.length) {
      return IconButton(
        icon: Icon(
          PppIcons.ui_row_delete,
          color: ColorPalette.accentColor,
        ),
        onPressed: () => _clearSeries(index),
      );
    }
    if (index == _header.values.length) {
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

  Widget _buildColumnSeparators() {
    final currentNumberOfSeries = _header.values.length;
    final children = <Widget>[];
    children.add(Flexible(
      flex: widget.entryTableConfig.firstColumnFlex,
      child: Container(),
    ));
    for (int i = 0;
        i <= currentNumberOfSeries &&
            i < widget.entryTableConfig.maximumNumberOfDataColumns;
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
    while (
        children.length <= widget.entryTableConfig.minimumNumberOfDataColumns) {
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
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: kHorizontalContentPadding,
        ),
        child: Row(
          children: children,
        ),
      ),
    );
  }

  Widget _buildTableHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: kHorizontalContentPadding,
      ),
      child: Column(
        children: [
          EntryRow(
            entryTableConfig: widget.entryTableConfig,
            key: UniqueKey(),
            row: _header,
            isHeader: true,
            seriesLabelHint: widget.seriesLabelHint,
            isSeriesLabelEditable: widget.isSeriesHeaderEditable,
          ),
          Divider(
            height: 1.0,
            thickness: 0.8,
            color: ColorPalette.accentColor,
          ),
        ],
      ),
    );
  }

  Widget _buildTableRows() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ColumnBuilder(
          itemCount: _rows.length,
          itemBuilder: (BuildContext context, int index) {
            final xLabelHint = index < widget.xLabelHints.length
                ? widget.xLabelHints[index]
                : widget.xLabelHints.last;
            final valueLabelHint = index < widget.valueHints.length
                ? widget.valueHints[index]
                : widget.valueHints.last;
            return Dismissible(
              onDismissed: (_) => _deleteEntryRow(index),
              direction: DismissDirection.endToStart,
              background: PppDismissibleBackground(),
              key: UniqueKey(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kHorizontalContentPadding,
                ),
                child: EntryRow(
                  entryTableConfig: widget.entryTableConfig,
                  usePercentageValue:
                      widget.entryTableConfig.isFunnel && index != 0,
                  row: _rows[index],
                  xLabelHint: xLabelHint,
                  valueLabelHint: valueLabelHint,
                ),
              ),
            );
          },
        ),
        _buildAddValuesButton(),
      ],
    );
  }

  Widget _buildAddValuesButton() {
    final currentNumberOfSeries = _header.values.length;
    final children = <Widget>[];
    // add the + button
    children.add(
      Flexible(
        fit: FlexFit.tight,
        flex: widget.entryTableConfig.firstColumnFlex,
        child: Align(
          alignment: widget.entryTableConfig.alignFirstColumnLeft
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
        i <= currentNumberOfSeries &&
            i < widget.entryTableConfig.maximumNumberOfDataColumns;
        i++) {
      children.add(
        Flexible(
          fit: FlexFit.tight,
          child: Container(),
        ),
      );
    }
    // make sure there are minimumNumberOfSeries placeholders
    while (
        children.length <= widget.entryTableConfig.minimumNumberOfDataColumns) {
      children.add(
        Flexible(
          fit: FlexFit.tight,
          child: Container(),
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: kHorizontalContentPadding - 16.0,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: children,
      ),
    );
  }

  void _addEntryRow() {
    widget.onAddX('');
    final numberOfSeries = _header.values.length;
    final values = <String>[];
    while (values.length < numberOfSeries) {
      values.add('');
    }
    setState(() {
      _rows.add(
        LabeledStringList(
          label: '',
          strings: values,
        )..addListener(() => _saveRows()),
      );
    });
    // force it in the DB right away
    _saveRows();
  }

  void _deleteEntryRow(int index) {
    widget.onRemoveX(index);
    _rows.removeAt(index);
    // set state to ensure remaining indexes are correct after deleting
    setState(() {});
    _saveRows();
  }

  void _addSeries() {
    widget.onAddSeries!('');
    _header.addValue('');
    _rows.forEach((rvh) {
      rvh.addValue('');
    });
    setState(() {});
    // force it in the DB right away
    _saveHeader();
    _saveRows();
  }

  void _clearSeries(int index) {
    widget.onRemoveSeries!(index);
    //_repository.updateSlideDataOf(widget.slide);
    _header.removeValueAt(index);
    _rows.forEach((rvh) {
      rvh.removeValueAt(index);
    });
    setState(() {});
  }

  void _saveHeader() {
    if (widget.onRenameSeries != null) {
      _header.values.asMap().forEach((index, name) {
        widget.onRenameSeries!(index, name ?? '');
      });
      _repository.updateSlideDataOf(widget.slide);
    }
  }

  void _saveRows() {
    _rows.asMap().forEach((xIndex, rvh) {
      widget.onRenameX(xIndex, rvh.label);
      rvh.values.asMap().forEach((index, value) {
        // fuck german keyboards and their commas for decimals
        final correctedDecimalValue = value!.replaceAll(',', '.');
        widget.onSetValue(
          index,
          xIndex,
          double.tryParse(correctedDecimalValue) ?? 0.0,
        );
      });
    });
    _repository.updateSlideDataOf(widget.slide);
  }
}

class EntryRow extends StatefulWidget {
  final LabeledStringList row;
  final String seriesLabelHint;
  final String? xLabelHint;
  final String? valueLabelHint;
  final EntryTableConfig entryTableConfig;
  final bool isHeader;
  final bool isSeriesLabelEditable;
  final bool usePercentageValue;
  final Key? key;

  EntryRow({
    required this.entryTableConfig,
    required this.row,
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
  final seriesControllers = <TextEditingController>[];
  final labelFN = FocusNode();
  final seriesFocusNodes = <FocusNode>[];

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
      final seriesController = TextEditingController()..text = value!;
      if (value != '') {
        if (widget.usePercentageValue && value != '') {
          seriesController.text = value.toPercentage();
        } else if (!widget.isHeader) {
          seriesController.text = value.dropDecimals();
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
          seriesControllers[index].text = seriesControllers[index]
              .text
              .removePercentage()
              .dropDecimals()
              .addPercentage();
        });
      } else {
        focusNode.selectAllOnFocus(seriesController);
        if (!widget.isHeader) {
          focusNode.doOnFocusLost(
            () => seriesControllers[index].text =
                seriesControllers[index].text.dropDecimals(),
          );
        }
      }
      seriesFocusNodes.add(focusNode);
    });
    labelFN.selectAllOnFocus(labelController);
  }

  List<Widget> _buildChildren() {
    final listOfWidgets = <Widget>[];
    listOfWidgets.add(_buildLabel());
    widget.row.values.asMap().forEach((index, value) {
      listOfWidgets.add(_buildValue(index, value));
    });

    if (listOfWidgets.length <=
        widget.entryTableConfig.minimumNumberOfDataColumns) {
      // if the list of widgets is less than minimumNumberOfDataColumns, let's
      // fill up until we have minimumNumberOfDataColumns so we have always at
      // least minimumNumberOfDataColumns columns
      while (listOfWidgets.length <=
          widget.entryTableConfig.minimumNumberOfDataColumns) {
        listOfWidgets.add(Expanded(child: Container()));
      }
    } else if (listOfWidgets.length <=
        widget.entryTableConfig.maximumNumberOfDataColumns) {
      // in other cases where we still have not reached the max number of series,
      // we add 1 column so we can let the user enter more series
      listOfWidgets.add(Expanded(child: Container()));
    }

    return listOfWidgets;
  }

  Widget _buildLabel() {
    return Flexible(
      flex: widget.entryTableConfig.firstColumnFlex,
      child: TextField(
        enabled: !widget.isHeader,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 16.0),
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          isDense: true,
          hintText: widget.xLabelHint,
          hintStyle: TextStyle(
            color: ColorPalette.editableHintColor,
          ),
        ),
        enableSuggestions: false,
        autocorrect: false,
        textAlign: widget.entryTableConfig.alignFirstColumnLeft
            ? TextAlign.start
            : TextAlign.center,
        controller: labelController,
        focusNode: labelFN,
        onChanged: (text) => widget.row.label = text,
        style: GoogleFonts.roboto(
          fontSize: robotoStandardFontSize,
          fontWeight: widget.isHeader ? FontWeight.bold : FontWeight.normal,
          color: widget.isHeader
              ? ColorPalette.primaryTextColor
              : ColorPalette.accentColor,
        ),
      ),
    );
  }

  Widget _buildValue(int index, String? value) {
    return Expanded(
      child: TextField(
        enabled: widget.isSeriesLabelEditable,
        keyboardType: widget.isHeader
            ? TextInputType.text
            : TextInputType.numberWithOptions(
                decimal: false,
                signed: true,
              ),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 16.0),
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
          isDense: true,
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
            text = widget.usePercentageValue
                ? text.fromPercentage()
                : text.dropDecimals();
          }
          widget.row.setValueAt(index, text);
        },
        style: GoogleFonts.roboto(
          fontSize: robotoStandardFontSize,
          fontWeight: widget.isHeader ? FontWeight.bold : FontWeight.normal,
          color: widget.isSeriesLabelEditable
              ? ColorPalette.accentColor
              : ColorPalette.primaryTextColor,
        ),
      ),
    );
  }
}

class EntryTableConfig {
  final int minimumNumberOfDataColumns;
  final int maximumNumberOfDataColumns;
  final int firstColumnFlex;
  final bool alignFirstColumnLeft;
  final bool isFunnel;

  const EntryTableConfig({
    this.minimumNumberOfDataColumns = 1,
    this.maximumNumberOfDataColumns = 1,
    this.firstColumnFlex = 1,
    this.alignFirstColumnLeft = false,
    this.isFunnel = false,
  });
}
