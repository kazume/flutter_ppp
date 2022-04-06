import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slides/table_slide.dart';
import 'package:ppp/data/model/slides/timeline_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/common/value_holders.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/dot.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/styles.dart';

enum TableStyle { table, timeline }

class Timeline extends TableOrTimeline {
  final TimelineSlide slide;

  Timeline({required this.slide})
      : super(
          slide: slide,
          style: TableStyle.timeline,
          columnOneFlex: 1,
          columnTwoFlex: 3,
        );
}

class PppTable extends TableOrTimeline {
  final TableSlide slide;
  final int columnOneFlex;
  final int columnTwoFlex;

  PppTable({
    required this.slide,
    required this.columnOneFlex,
    required this.columnTwoFlex,
  }) : super(
          slide: slide,
          style: TableStyle.table,
          columnOneFlex: columnOneFlex,
          columnTwoFlex: columnTwoFlex,
        );
}

abstract class TableOrTimeline extends StatelessWidget {
  final TableSlide slide;
  final TableStyle style;
  final int columnOneFlex;
  final int columnTwoFlex;

  TableOrTimeline({
    required this.slide,
    required this.style,
    required this.columnOneFlex,
    required this.columnTwoFlex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: kHorizontalContentPadding,
      ),
      child: Stack(
        children: [
          _buildSeparator(),
          ColumnBuilder(
            itemCount: slide.tableRows.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        flex: columnOneFlex,
                        child: Padding(
                          padding: const EdgeInsets.only(
                            top: 20.0,
                            bottom: 20.0,
                          ),
                          child: Text(
                            slide.tableRows[index].header,
                            style: GoogleFonts.roboto(
                              fontSize: robotoStandardFontSize,
                              fontWeight: FontWeight.w700,
                              color: style == TableStyle.table || index % 2 == 0
                                  ? ColorPalette.primaryTextColor
                                  : ColorPalette.alternateRowTextColor,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 36,
                        child: style == TableStyle.timeline
                            ? Center(
                                child: Dot(
                                  size: 8.0,
                                  color: style == TableStyle.table ||
                                          index % 2 == 0
                                      ? ColorPalette.primaryTextColor
                                      : ColorPalette.alternateRowTextColor,
                                ),
                              )
                            : Container(),
                      ),
                      Expanded(
                        flex: columnTwoFlex,
                        child: Padding(
                          padding: const EdgeInsets.only(
                            top: 20.0,
                            bottom: 20.0,
                          ),
                          child: Text(
                            slide.tableRows[index].content!,
                            style: GoogleFonts.roboto(
                              fontSize: robotoStandardFontSize,
                              color: style == TableStyle.table || index % 2 == 0
                                  ? ColorPalette.primaryTextColor
                                  : ColorPalette.alternateRowTextColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  style == TableStyle.table &&
                          index < slide.tableRows.length - 1
                      ? Divider(
                          color: ColorPalette.dividerColor,
                          height: 1,
                        )
                      : Container(),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSeparator() {
    return Positioned.fill(
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            flex: columnOneFlex,
            child: Container(),
          ),
          SizedBox(
            width: 36,
            child: VerticalDivider(thickness: 0.8),
          ),
          Expanded(
            flex: columnTwoFlex,
            child: Container(),
          ),
        ],
      ),
    );
  }
}

class EditableTableRow extends StatefulWidget {
  final LabeledStringList labeledStringList;
  final double? dotSize;
  final bool showDot;
  final int firstColumnFlex;
  final int secondColumnFlex;
  final double addIconWidth;

  EditableTableRow({
    required this.labeledStringList,
    this.dotSize,
    this.showDot = false,
    required this.firstColumnFlex,
    required this.secondColumnFlex,
    required this.addIconWidth,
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
    _titleController.text = widget.labeledStringList.label;
    _contentController.text = widget.labeledStringList.values[0];
    _titleFocusNode.selectAllOnFocus(_titleController);
    _contentFocusNode.selectAllOnFocus(_contentController);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 14.0),
              child: Icon(PppIcons.ui_reorder, size: 20.0),
            ),
            Expanded(
              flex: widget.firstColumnFlex,
              child: TextField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(vertical: 16),
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  isDense: true,
                  hintText: I18n.of(context).checklistSlideHintText,
                  hintStyle: editableRobotoStyle,
                ),
                textCapitalization: TextCapitalization.sentences,
                enableSuggestions: true,

                maxLines: null,
                textInputAction: TextInputAction.done,
                //textAlign: TextAlign.start,
                controller: _titleController,
                focusNode: _titleFocusNode,
                onChanged: (text) {
                  widget.labeledStringList.label = text;
                },
                style:
                editableRobotoStyle.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            HorizontalSpacer(widget.addIconWidth),
            Expanded(
              flex: widget.secondColumnFlex,
              child: TextField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(vertical: 16),
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  isDense: true,
                  hintText: I18n.of(context).checklistSlideHintText,
                  hintStyle: editableRobotoStyle,
                ),
                enableSuggestions: true,
                textCapitalization: TextCapitalization.sentences,

                maxLines: null,
                textInputAction: TextInputAction.done,
                //textAlign: TextAlign.start,
                controller: _contentController,
                focusNode: _contentFocusNode,
                onChanged: (text) {
                  widget.labeledStringList.setValueAt(0, text);
                },
                style: editableRobotoStyle,
              ),
            ),
          ],
        ),
        Positioned.fill(
          child: Row(
            children: [
              HorizontalSpacer(34.0),
              Flexible(
                flex: widget.firstColumnFlex,
                child: Container(),
              ),
              SizedBox(
                width: widget.addIconWidth,
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: widget.showDot
                          ? Dot(
                        size: widget.dotSize,
                        color: ColorPalette.accentColor,
                      )
                          : Container(),
                    ),
                    Row(
                      children: [
                        Expanded(child: Container()),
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
                      ],
                    )
                  ],
                ),
              ),
              Flexible(
                flex: widget.secondColumnFlex,
                child: Container(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
