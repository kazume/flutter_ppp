import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/table_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/common/value_holders.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/empty_state.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/elements/table_timeline.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:reorderables/reorderables.dart';

class TableSlideWidgetBuilder extends SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is TableSlide) {
      return TableSlideEditWidget(slide);
    }
    return ErrorContainer('Slide is not of type TableSlide');
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      sortOrder: 7,
      semanticsLabel: getDefaultName(context),
      assetPath: 'assets/svg/table.svg',
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is TableSlide) {
      return TableSlideWidget(slide);
    }
    return ErrorContainer('Slide is not of type TableSlide');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).tableSlideDefaultName;
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).tableSlideEditHint;
  }
}

const firstColumnFlex = 1;
const secondColumnFlex = 2;

class TableSlideWidget extends StatelessWidget {
  final TableSlide slide;

  TableSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(
      slide: slide,
      showContent: false,
      child: slide.tableRows.isNotEmpty
          ? PppTable(
              slide: slide,
              columnOneFlex: 1,
              columnTwoFlex: 2,
            )
          : EmptySlideContent(),
    );
  }
}

class TableSlideEditWidget extends StatefulWidget {
  final TableSlide tableSlide;

  TableSlideEditWidget(this.tableSlide);

  @override
  _TableSlideEditWidgetState createState() => _TableSlideEditWidgetState();
}

class _TableSlideEditWidgetState extends State<TableSlideEditWidget> {
  final _controller = ScrollController();
  var _rows = <LabeledStringList>[];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadItems();
  }

  @override
  Widget build(BuildContext context) {
    return SliverEditableNameAndContentFrame(
      slide: widget.tableSlide,
      controller: _controller,
      showContent: false,
      slivers: [
        ReorderableSliverList(
          delegate: ReorderableSliverChildListDelegate(_buildTiles()),
          onReorder: (oldIndex, newIndex) {
            widget.tableSlide.move(from: oldIndex, to: newIndex);
            _loadItems();
          },
        )
      ],
      sliverFillRemaining: _buildAddIcon(),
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
                widget.tableSlide.deleteAt(index);
                _loadItems();
              },
              background: PppDismissibleBackground(),
              secondaryBackground: PppDismissibleBackground(
                direction: DismissDirection.startToEnd,
              ),
              key: UniqueKey(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kHorizontalContentPadding,
                ),
                child: EditableTableRow(
                  labeledStringList: lsl,
                  showDot: false,
                  key: Key('$index'),
                  firstColumnFlex: firstColumnFlex,
                  secondColumnFlex: secondColumnFlex,
                  addIconWidth: 44,
                ),
              ),
            ),
            index < widget.tableSlide.tableRows.length - 1
                ? Divider(
                    indent: kHorizontalContentPadding + 34.0,
                    endIndent: kHorizontalContentPadding,
                    color: ColorPalette.dividerColor,
                    height: 1,
                  )
                : Container(),
          ],
        ),
      );
    });
    return tiles;
  }

  Widget _buildAddIcon() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: kHorizontalContentPadding,
      ),
      child: Row(
        children: [
          HorizontalSpacer(34.0),
          Flexible(
            flex: firstColumnFlex,
            child: Container(),
          ),
          IconButton(
            icon: Icon(
              PppIcons.ui_row_add,
              color: ColorPalette.accentColor,
            ),
            onPressed: _addEntryRow,
          ),
          Flexible(
            flex: secondColumnFlex,
            child: Container(),
          ),
        ],
      ),
    );
  }

  void _addEntryRow() {
    widget.tableSlide.add('', '');
    _loadItems();
    Future.delayed(
      afterAddScrollDelay,
          () => _controller.animateTo(
        _controller.position.maxScrollExtent,
        duration: Duration(milliseconds: 500),
        curve: Curves.fastOutSlowIn,
      ),
    );
  }

  void _saveRows() {
    _rows.asMap().forEach((index, labeledStringList) {
      widget.tableSlide.changeTitleAt(index, labeledStringList.label);
      widget.tableSlide.changeContentAt(index, labeledStringList.values[0]);
    });
  }

  void _loadItems() {
    _rows = List.of(widget.tableSlide.tableRows.map(
      (row) => LabeledStringList(
        label: row.header,
        strings: [row.content ?? 'duh!'],
      )..addListener(() => _saveRows()),
    ));
    setState(() {});
  }
}
