import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/table_slide.dart';
import 'package:ppp/data/model/slides/timeline_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/value_holders.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';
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
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    return Scaffold(
      appBar: PppAppBar(),
      body: ErrorContainer('InfoWidget for TimelineSlide not yet implemented'),
    );
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) =>
      SummaryWidget(
        title: getDefaultName(context),
        iconData: PppIcons.add_slide_timeline,
        onTap: createSlide,
      );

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
    return Container(
      child: Center(
        child: Column(
          children: [
            Text('I am a Time Line :>'),
            Divider(),
            ...slide.tableRows.map(
              (e) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      e.header,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Flexible(
                      child: Text(
                        e.content,
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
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
  @override
  Widget build(BuildContext context) {
    return EditableNameAndContentFrame(
      slide: widget.timelineSlide,
      child: TableInput(widget.timelineSlide),
    );
  }
}

class TableInput extends StatefulWidget {
  final TableSlide slide;

  TableInput(this.slide);

  @override
  _TableInputState createState() => _TableInputState();
}

class _TableInputState extends State<TableInput> {
  Repository _repository;
  final _rows = List<LabeledStringList>();

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _repository = Provider.of<Repository>(context);
    print((widget.slide is TableSlide).toString());
    debugLoadSomeDataIfEmpty().then((_) => _loadItems());
    _loadItems();
  }

  @override
  Widget build(BuildContext context) {
    print('build with length = ${_rows.length}');
    return ReorderableColumn(
      scrollController: ScrollController(),
      onReorder: (_, __) {},
      children: _buildTiles(),
    );
  }

  List<Widget> _buildTiles() {
    final tiles = List<Widget>();
    _rows.asMap().forEach((index, lsl) {
      tiles.add(
        Column(
          key: Key('$index'),
          children: [
            Dismissible(
              onDismissed: (_) {
                //widget.checklistSlide.removeAt(index);
                //_repository.updateSlideDataOf(widget.checklistSlide);
                //_loadItems();
                //setState(() {});
              },
              direction: DismissDirection.endToStart,
              background: PppDismissibleBackground(),
              key: UniqueKey(),
              child: EditableTableRow(
                labeledStringList: lsl,
                key: Key('$index'),
              ),
            ),
            index < _rows.length - 1
                ? Divider(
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

  void _saveRows() {
    _rows.asMap().forEach((index, labeledStringList) {
      widget.slide.changeTitleAt(index, labeledStringList.label);
      widget.slide.changeContentAt(index, labeledStringList.values[0]);
    });
  }

  void _loadItems() {
    _rows.clear();
    _rows.addAll(widget.slide.tableRows.map(
      (row) => LabeledStringList(
        label: row.header,
        strings: [row.content],
      )..addListener(() => _saveRows()),
    ));
  }

  Future<void> debugLoadSomeDataIfEmpty() async {
    if (widget.slide.tableRows.isEmpty) {
      widget.slide.add('title', 'content');
      widget.slide.add('title', 'content');
      widget.slide.add('title', 'content');
      widget.slide.add('title', 'content');
      widget.slide.add('title', 'content');
      await _repository.updateSlideDataOf(widget.slide);
      print('slide has ${widget.slide.tableRows.length} items');
      setState(() {});
    }
  }
}

class EditableTableRow extends StatefulWidget {
  final LabeledStringList labeledStringList;

  EditableTableRow({
    @required this.labeledStringList,
    Key key,
  }) : super(key: key);

  @override
  _EditableTableRowState createState() => _EditableTableRowState();
}

class _EditableTableRowState extends State<EditableTableRow> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(widget.labeledStringList.label),
        Text(widget.labeledStringList.values[0]),
      ],
    );
  }
}
