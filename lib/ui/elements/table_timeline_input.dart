import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slides/table_slide.dart';
import 'package:ppp/data/model/slides/timeline_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/common/value_holders.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/dot.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:provider/provider.dart';
import 'package:reorderables/reorderables.dart';

enum TableInputStyle { table, timeline }

class PppTableInput extends TableOrTimelineInput {
  final TableSlide slide;

  PppTableInput({required this.slide})
      : super(slide: slide, style: TableInputStyle.table);
}

class TimelineInput extends TableOrTimelineInput {
  final TimelineSlide slide;

  TimelineInput({required this.slide})
      : super(slide: slide, style: TableInputStyle.timeline);
}

abstract class TableOrTimelineInput extends StatefulWidget {
  final TableSlide? slide;
  final TableInputStyle? style;

  TableOrTimelineInput({
    this.slide,
    this.style,
  });

  @override
  _TableOrTimelineInputState createState() => _TableOrTimelineInputState();
}

class _TableOrTimelineInputState extends State<TableOrTimelineInput> {
  late Repository _repository;
  var _rows = <LabeledStringList>[];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _repository = Provider.of<Repository>(context);
    _loadItems();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            _buildColumnSeparator(),
            ReorderableColumn(
              scrollController: ScrollController(),
              // TODO: reordering "down" doesn't work - derp
              onReorder: (oldIndex, newIndex) {
                print('old index = $oldIndex, new index = $newIndex');
                widget.slide!.move(from: oldIndex, to: newIndex);
                _repository
                    .updateSlideDataOf(widget.slide!)
                    .then((value) => _loadItems());
              },
              children: _buildTiles(),
            ),
          ],
        ),
        _buildAddIcon(),
      ],
    );
  }

  Widget _buildAddIcon() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        HorizontalSpacer(51.0),
        Expanded(
          child: Container(
            height: 44,
            child: _AddIconButton(_addEntryRow),
          ),
        ),
      ],
    );
  }

  Widget _buildColumnSeparator() {
    return Positioned.fill(
      child: Row(
        children: [
          // for some reason, this weird spacer is needed to center dot
          // TODO: check this layout
          HorizontalSpacer(51),
          Flexible(
            flex: 1,
            child: Container(),
          ),
          Flexible(
            flex: 2,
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
        ],
      ),
    );
  }

  List<Widget> _buildTiles() {
    final tiles = <Widget>[];
    _rows.asMap().forEach((index, lsl) {
      tiles.add(
        Column(
          key: Key('$index'),
          children: [
            Dismissible(
              onDismissed: (_) {
                widget.slide!.deleteAt(index);
                _repository
                    .updateSlideDataOf(widget.slide!)
                    .then((value) => _loadItems());
              },
              direction: DismissDirection.endToStart,
              background: PppDismissibleBackground(),
              key: UniqueKey(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kHorizontalContentPadding,
                ),
                child: EditableTableRow(
                  labeledStringList: lsl,
                  showDot: widget.style == TableInputStyle.timeline,
                  dotSize: 8.0,
                  key: Key('$index'),
                ),
              ),
            ),
            widget.style == TableInputStyle.table && index < _rows.length - 1
                ? Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: kHorizontalContentPadding,
                    ),
                    child: Divider(
                      color: ColorPalette.accentColor,
                      height: 1,
                    ),
                  )
                : Container(),
          ],
        ),
      );
    });
    return tiles;
  }

  void _addEntryRow() {
    widget.slide!.add('', '');
    _repository.updateSlideDataOf(widget.slide!).then((value) => _loadItems());
  }

  void _saveRows() {
    _rows.asMap().forEach((index, labeledStringList) {
      widget.slide!.changeTitleAt(index, labeledStringList.label);
      widget.slide!.changeContentAt(index, labeledStringList.values[0]);
    });
    _repository.updateSlideDataOf(widget.slide!);
  }

  void _loadItems() {
    _rows = List.of(widget.slide!.tableRows!.map(
      (row) => LabeledStringList(
        label: row.header,
        strings: [row.content ?? 'duh!'],
      )..addListener(() => _saveRows()),
    ));
    setState(() {});
  }
}

class EditableTableRow extends StatefulWidget {
  final LabeledStringList labeledStringList;
  final double? dotSize;
  final bool showDot;

  EditableTableRow({
    required this.labeledStringList,
    this.dotSize,
    this.showDot = false,
    Key? key,
  }) : super(key: key) {
    if (showDot) {
      assert(
        dotSize != null,
        'dotSize can\'t be null if showDot is true',
      );
    }
  }

  @override
  _EditableTableRowState createState() => _EditableTableRowState();
}

class _EditableTableRowState extends State<EditableTableRow> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _titleFocusNode = FocusNode();
  final _contentFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // print(widget.labeledStringList);
    _titleController.text = widget.labeledStringList.label;
    _contentController.text = widget.labeledStringList.values[0];
    _titleFocusNode.selectAllOnFocus(_titleController);
    _contentFocusNode.selectAllOnFocus(_contentController);
  }

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Padding(
        padding: const EdgeInsets.only(right: 14.0),
        child: Icon(PppIcons.ui_reorder, size: 20.0),
      ),
      Expanded(
        flex: 1,
        child: TextField(
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(
              top: 16.0,
              bottom: 16.0,
              right: 14.0,
            ),
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            isDense: true,
            hintText: I18n.of(context)!.checklistSlideHintText,
            hintStyle:
                GoogleFonts.roboto(color: ColorPalette.editableHintColor),
          ),
          textCapitalization: TextCapitalization.sentences,
          enableSuggestions: false,
          autocorrect: false,
          maxLines: null,
          textInputAction: TextInputAction.done,
          //textAlign: TextAlign.start,
          controller: _titleController,
          focusNode: _titleFocusNode,
          onChanged: (text) {
            widget.labeledStringList.label = text;
          },
          style: GoogleFonts.roboto(
            fontSize: robotoStandardFontSize,
            fontWeight: FontWeight.w700,
            color: ColorPalette.accentColor,
          ),
        ),
      ),
      widget.showDot
          ? Dot(
              size: widget.dotSize,
              color: ColorPalette.accentColor,
            )
          : Container(),
      Expanded(
        flex: 2,
        child: TextField(
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(
              top: 16.0,
              bottom: 16.0,
              left: 14.0,
            ),
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            isDense: true,
            hintText: I18n.of(context)!.checklistSlideHintText,
            hintStyle:
                GoogleFonts.roboto(color: ColorPalette.editableHintColor),
          ),
          enableSuggestions: false,
          textCapitalization: TextCapitalization.sentences,
          autocorrect: false,
          maxLines: null,
          textInputAction: TextInputAction.done,
          //textAlign: TextAlign.start,
          controller: _contentController,
          focusNode: _contentFocusNode,
          onChanged: (text) {
            widget.labeledStringList.setValueAt(0, text);
          },
          style: GoogleFonts.roboto(
            fontSize: robotoStandardFontSize,
            color: ColorPalette.accentColor,
          ),
        ),
      ),
    ]);
  }
}

class _AddIconButton extends StatelessWidget {
  final VoidCallback onPressed;

  _AddIconButton(this.onPressed);

  @override
  Widget build(BuildContext context) {
    return CustomMultiChildLayout(
      children: [
        LayoutId(
          id: 0,
          child: IconButton(
            icon: Icon(
              PppIcons.ui_row_add,
              color: ColorPalette.accentColor,
            ),
            onPressed: onPressed,
          ),
        ),
      ],
      delegate: _AddIconButtonDelegate(),
    );
  }
}

class _AddIconButtonDelegate extends MultiChildLayoutDelegate {
  @override
  void performLayout(Size size) {
    final childSize = layoutChild(0, BoxConstraints.loose(size));
    final xOffset = size.width / 3 - childSize.width / 2 + 1;
    positionChild(0, Offset(xOffset, 0.0));
  }

  @override
  bool shouldRelayout(covariant MultiChildLayoutDelegate oldDelegate) {
    return false;
  }
}
