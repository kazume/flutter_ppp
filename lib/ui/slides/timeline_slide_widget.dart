import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/timeline_slide.dart';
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
import 'package:ppp/ui/elements/table_timeline_input.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:reorderables/reorderables.dart';

class TimelineSlideWidgetBuilder extends SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is TimelineSlide) {
      return TimelineSlideEditWidget(slide);
    }
    return ErrorContainer('Slide is not of type TimelineSlide');
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      sortOrder: 6,
      semanticsLabel: getDefaultName(context),
      assetPath: 'assets/svg/timeline.svg',
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is TimelineSlide) {
      return TimelineSlideWidget(slide);
    }
    return ErrorContainer('Slide is not of type Timeline');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).timelineSlideDefaultName;
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).timelideSlideEditHint;
  }
}

class TimelineSlideWidget extends StatelessWidget {
  final TimelineSlide slide;

  TimelineSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(
      slide: slide,
      showContent: slide.tableRows.isNotEmpty,
      child: slide.tableRows.isNotEmpty
          ? Timeline(slide: slide)
          : EmptySlideContent(),
    );
  }
}

class TimelineSlideEditWidget extends StatefulWidget {
  final TimelineSlide timelineSlide;

  TimelineSlideEditWidget(this.timelineSlide);

  @override
  _TimelineSlideEditWidgetState createState() =>
      _TimelineSlideEditWidgetState();
}

class _TimelineSlideEditWidgetState extends State<TimelineSlideEditWidget> {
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
      slide: widget.timelineSlide,
      controller: _controller,
      slivers: [
        ReorderableSliverList(
          delegate: ReorderableSliverChildListDelegate(_buildTiles()),
          onReorder: (oldIndex, newIndex) {
            widget.timelineSlide.move(from: oldIndex, to: newIndex);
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
                widget.timelineSlide.deleteAt(index);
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
                  showDot: true,
                  dotSize: 8.0,
                  key: Key('$index'),
                ),
              ),
            ),
          ],
        ),
      );
    });
    return tiles;
  }

  Widget _buildAddIcon() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        HorizontalSpacer(22.0),
        Expanded(
          child: Container(
            height: 44,
            child: AddIconButton(_addEntryRow),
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

  void _addEntryRow() {
    widget.timelineSlide.add('', '');
    _loadItems();
  }

  void _saveRows() {
    _rows.asMap().forEach((index, labeledStringList) {
      widget.timelineSlide.changeTitleAt(index, labeledStringList.label);
      widget.timelineSlide.changeContentAt(index, labeledStringList.values[0]);
    });
  }

  void _loadItems() {
    _rows = List.of(widget.timelineSlide.tableRows.map(
      (row) => LabeledStringList(
        label: row.header,
        strings: [row.content ?? 'duh!'],
      )..addListener(() => _saveRows()),
    ));
    setState(() {});
  }
}
