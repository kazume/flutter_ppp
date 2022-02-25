import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/ppp_buttons.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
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
  Widget buildInfoWidget(BuildContext context) {
    return Scaffold(
      appBar: PppAppBar(),
      body: ErrorContainer('Checklist Info not yet implemented'),
    );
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
    final repo = Provider.of<Repository>(context);

    return NameAndContentFrame(
      slide: slide,
      showContent: slide.items.isNotEmpty,
      child: slide.items.isNotEmpty
          ? ColumnBuilder(
              itemCount: slide.items.length,
              itemBuilder: (context, index) {
                final item = slide.items[index];
                final style = GoogleFonts.roboto(
                  fontSize: robotoStandardFontSize,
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
                        //repo.updateSlideDataOf(slide);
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
          : SizedBox(
              height: MediaQuery.of(context).size.height / 2,
              child: EmptyStateIconButton(),
            ),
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
  late Repository _repository;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _repository = Provider.of<Repository>(context);
    _loadItems();
  }

  @override
  Widget build(BuildContext context) {
    return EditableNameAndContentFrame(
      slide: widget.checklistSlide,
      child: Container(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: kHorizontalContentPadding - 14.0,
              ),
              child: IconButton(
                icon: Icon(
                  PppIcons.ui_row_add,
                  color: ColorPalette.accentColor,
                ),
                onPressed: () => _addItem(),
              ),
            ),
            // TODO: use ReorderableListview when they fix it
            // https://github.com/flutter/flutter/issues/25789
            ReorderableColumn(
              scrollController: ScrollController(),
              onReorder: (int oldIndex, int newIndex) {
                widget.checklistSlide.move(oldIndex, newIndex);
                //_repository.updateSlideDataOf(widget.checklistSlide);
                setState(() {
                  _loadItems();
                });
              },
              children: _buildTiles(),
            ),
          ],
        ),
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
                //_repository.updateSlideDataOf(widget.checklistSlide);
                _loadItems();
                setState(() {});
              },
              direction: DismissDirection.endToStart,
              background: PppDismissibleBackground(),
              key: UniqueKey(),
              child: EditableChecklistTile(
                lbl,
                key: Key('$index'),
              ),
            ),
            index < _items.length - 1
                ? Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: kHorizontalContentPadding,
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
            )..addListener(
                () {
                  widget.checklistSlide.renameAt(index, _items[index].label);
                  //_repository.updateSlideDataOf(widget.checklistSlide);
                },
              ),
          ),
        );
  }

  void _addItem() {
    setState(() {
      widget.checklistSlide.add('');
      // we want the new one at the top :)
      int lastIndex = widget.checklistSlide.items.length - 1;
      widget.checklistSlide.move(lastIndex, 0);
      //_repository.updateSlideDataOf(widget.checklistSlide);
      _loadItems();
    });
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
    return Row(children: [
      Padding(
        padding: const EdgeInsets.only(
          left: kHorizontalContentPadding,
          right: 8.0,
        ),
        child: Icon(
          PppIcons.ui_reorder,
          size: 18.0,
        ),
      ),
      Expanded(
        child: TextField(
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(
              vertical: 16.0,
              horizontal: 8.0,
            ),
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            isDense: true,
            hintText: I18n.of(context).checklistSlideHintText,
            hintStyle:
                GoogleFonts.roboto(color: ColorPalette.editableHintColor),
          ),
          textInputAction: TextInputAction.done,
          enableSuggestions: false,
          autocorrect: false,
          maxLines: null,
          //textAlign: TextAlign.start,
          controller: _textController,
          focusNode: _focusNode,
          onChanged: (text) {
            widget.item.label = text;
          },
          style: GoogleFonts.roboto(
            fontSize: robotoStandardFontSize,
            color: widget.item.values[0] == true
                ? ColorPalette.oddBackgroundColor
                : ColorPalette.accentColor,
            decoration: widget.item.values[0] == true
                ? TextDecoration.lineThrough
                : null,
          ),
        ),
      ),
    ]);
  }
}
