import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/checklist_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/value_holders.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/empty_state.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:ppp/ui/styles.dart';
import 'package:provider/provider.dart';
import 'package:reorderables/reorderables.dart';

class ChecklistSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is ChecklistSlide) {
      return ChecklistSlideEditWidget(slide);
    }
    return ErrorContainer('Slide is not of type ChartSlide');
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      sortOrder: 12,
      semanticsLabel: getDefaultName(context),
      assetPath: 'assets/svg/checklist.svg',
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is ChecklistSlide) return ChecklistSlideWidget(slide);
    return ErrorContainer('slide is not of type Checklist');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).checklistSlideDefaultName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).checklistSlideEditHint.toLowerCase();
  }
}

class ChecklistSlideWidget extends StatelessWidget {
  final ChecklistSlide slide;

  const ChecklistSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    final isStateEmpty = slide.items.isEmpty &&
        (slide.content == null || slide.content!.isEmpty);
    return NameAndContentFrame(
      slide: slide,
      child: !isStateEmpty
          ? ColumnBuilder(
              itemCount: slide.items.length,
              itemBuilder: (context, index) {
                final item = slide.items[index];
                final style = nonEditableRobotoStyle.copyWith(
                  decoration: item.checked ? TextDecoration.lineThrough : null,
                  color: item.checked
                      ? ColorPalette.oddBackgroundColor
                      : ColorPalette.primaryTextColor,
                );
                return Column(
                  children: [
                    ListTile(
                      title: Padding(
                        padding: const EdgeInsets.only(
                          right: kHorizontalContentPadding,
                          top: 8.0,
                          bottom: 8.0,
                        ),
                        child: Text(
                          item.name!,
                          style: style,
                        ),
                      ),
                      leading: Padding(
                        padding: const EdgeInsets.only(
                          left: kHorizontalContentPadding - 18.0,
                        ),
                        child: GestureDetector(
                          child: Container(
                            height: double.infinity,
                            child: Icon(
                              item.checked
                                  ? Icons.check_box
                                  : Icons.check_box_outline_blank,
                              color: item.checked
                                  ? ColorPalette.oddBackgroundColor
                                  : ColorPalette.primaryTextColor,
                            ),
                          ),
                        ),
                      ),
                      onTap: () {
                        slide.toggleCheckedAt(index);
                        Provider.of<Repository>(context, listen: false)
                            .updateSlide(slide);
                      },
                    ),
                    index < slide.items.length - 1
                        ? Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: kHorizontalContentPadding,
                            ),
                            child: Divider(
                              height: 1,
                              color: Colors.black12,
                            ),
                          )
                        : Container(),
                  ],
                );
              },
            )
          : EmptySlideContent(),
    );
  }
}

class ChecklistSlideEditWidget extends StatefulWidget {
  final ChecklistSlide checklistSlide;

  ChecklistSlideEditWidget(this.checklistSlide);

  @override
  _ChecklistSlideEditWidgetState createState() =>
      _ChecklistSlideEditWidgetState();
}

class _ChecklistSlideEditWidgetState extends State<ChecklistSlideEditWidget> {
  var _items = <LabeledBooleanList>[];
  final _controller = ScrollController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadItems();
  }

  @override
  Widget build(BuildContext context) {
    return SliverEditableNameAndContentFrame(
      slide: widget.checklistSlide,
      controller: _controller,
      slivers: [
        ReorderableSliverList(
          onReorder: (int oldIndex, int newIndex) {
            widget.checklistSlide.move(oldIndex, newIndex);
            setState(() {
              _loadItems();
            });
          },
          delegate: ReorderableSliverChildListDelegate(
            _buildTiles(),
          ),
        ),
      ],
      sliverFillRemaining: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              kHorizontalContentPadding + 20.0,
              0.0,
              kHorizontalContentPadding - 14.0,
              20.0,
            ),
            child: IconButton(
              icon: Icon(
                PppIcons.ui_row_add,
                color: ColorPalette.accentColor,
              ),
              onPressed: () => _addItem(),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildTiles() {
    final tiles = <Widget>[];
    _items.asMap().forEach((index, lbl) {
      tiles.add(
        Column(
          key: Key('$index'),
          children: [
            Dismissible(
              onDismissed: (_) {
                widget.checklistSlide.removeAt(index);
                _loadItems();
                setState(() {});
              },
              //direction: DismissDirection.endToStart,
              background: PppDismissibleBackground(),
              secondaryBackground: PppDismissibleBackground(
                direction: DismissDirection.startToEnd,
              ),
              key: UniqueKey(),
              child: EditableChecklistTile(
                lbl,
                key: Key('$index'),
              ),
            ),
            index < _items.length - 1
                ? Padding(
                    padding: const EdgeInsets.only(
                      left: kHorizontalContentPadding + 34,
                      right: kHorizontalContentPadding,
                    ),
                    child: Divider(
                      color: ColorPalette.dividerColor,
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

  void _loadItems() {
    _items.clear();
    widget.checklistSlide.items.asMap().forEach(
          (index, checkListItem) => _items.add(
            LabeledBooleanList(
              label: checkListItem.name ?? '',
              booleans: [checkListItem.checked],
            )..addListener(() {
                widget.checklistSlide.renameAt(index, _items[index].label);
              }),
          ),
        );
  }

  void _addItem() {
    setState(() {
      widget.checklistSlide.add('');
      _loadItems();
    });
    Future.delayed(
      afterAddScrollDelay,
      () => _controller.animateTo(
        _controller.position.maxScrollExtent,
        duration: Duration(milliseconds: 500),
        curve: Curves.fastOutSlowIn,
      ),
    );
  }
}

class EditableChecklistTile extends StatefulWidget {
  final LabeledBooleanList item;

  EditableChecklistTile(this.item, {Key? key}) : super(key: key);

  @override
  _EditableChecklistTileState createState() => _EditableChecklistTileState();
}

class _EditableChecklistTileState extends State<EditableChecklistTile> {
  final _textController = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _textController.text = widget.item.label;
    _focusNode.selectAllOnFocus(_textController);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: kHorizontalContentPadding,
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(
              right: 16.0,
            ),
            child: Icon(
              PppIcons.ui_reorder,
              size: 18.0,
            ),
          ),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                contentPadding: EdgeInsets.symmetric(vertical: 16.0),
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                isDense: true,
                hintText: I18n.of(context).checklistSlideHintText,
                hintStyle: editableRobotoStyle,
              ),
              textInputAction: TextInputAction.done,
              enableSuggestions: true,

              textCapitalization: TextCapitalization.sentences,
              maxLines: null,
              //textAlign: TextAlign.start,
              controller: _textController,
              focusNode: _focusNode,
              onChanged: (text) => widget.item.label = text,
              style: editableRobotoStyle.copyWith(
                color: widget.item.values[0] == true
                    ? ColorPalette.oddBackgroundColor
                    : ColorPalette.accentColor,
                decoration: widget.item.values[0] == true
                    ? TextDecoration.lineThrough
                    : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
