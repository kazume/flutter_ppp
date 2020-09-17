import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/minimum_viable_product_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/labeled_value_lists.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';
import 'package:reorderables/reorderables.dart';

const arrowSize = 18.0;

class MvpSlideWidgetBuilder extends SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is MinimumViableProductSlide) {
      return MvpSlideEditWidget(slide);
    }
    return ErrorContainer('slide is not of type \'MVP\'');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    return ErrorContainer();
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      title: 'MVP',
      iconData: PppIcons.add_slide_mvp,
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is MinimumViableProductSlide) {
      return MvpSlideWidget(slide);
    }
    return ErrorContainer('slide is not of type \'MVP\'');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).mvpSlideDefaultName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).mvpSlideEditHint.toLowerCase();
  }
}

class MvpSlideWidget extends StatelessWidget {
  final MinimumViableProductSlide mvpSlide;

  MvpSlideWidget(this.mvpSlide);

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(
      slide: mvpSlide,
      child: _buildChild(context),
    );
    // return NameAndContentFrame(
    //   slide: mvpSlide,
    //   child: mvpSlide.all.isNotEmpty
    //       ? IntrinsicHeight(
    //           child: Row(
    //             mainAxisSize: MainAxisSize.max,
    //             crossAxisAlignment: CrossAxisAlignment.stretch,
    //             children: [
    //               Expanded(
    //                 child: _buildColumn(context, mustHave: true),
    //               ),
    //               Padding(
    //                 padding: const EdgeInsets.symmetric(horizontal: 20.0),
    //                 child: Container(
    //                   width: 1.0,
    //                   color: Colors.black12,
    //                 ),
    //               ),
    //               Expanded(
    //                 child: _buildColumn(context, mustHave: false),
    //               ),
    //             ],
    //           ),
    //         )
    //       : Align(
    //           alignment: Alignment.center,
    //           child: GestureDetector(
    //             // TODO: cleaner alternative to providing BottomBarFrame?
    //             onTap: Provider.of<BottomBarFrame>(context).fabAction,
    //             child: Icon(
    //               Icons.help,
    //               size: MediaQuery.of(context).size.width / 5,
    //               color: ColorPalette.accentColor,
    //             ),
    //           ),
    //         ),
    // );
  }

  Widget _buildChild(BuildContext context) {
    final mustHaves = mvpSlide.mustHaves ?? List<String>();
    final niceToHaves = mvpSlide.niceToHaves ?? List<String>();
    final numberOfRows = max(mustHaves.length, niceToHaves.length);
    return Stack(
      children: [
        _buildVerticalDivider(),
        Column(
          children: [
            _buildRow(
              context: context,
              firstString: I18n.of(context).mvpSlideMustHaveLabel,
              secondString: I18n.of(context).mvpSlideNiceToHaveLabel,
              isHeader: true,
            ),
            VerticalSpacer(22.0),
            ColumnBuilder(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              itemCount: numberOfRows,
              itemBuilder: (context, index) {
                String mustHave = '';
                try {
                  mustHave = mustHaves[index];
                } catch (e) {}
                String niceToHave = '';
                try {
                  niceToHave = niceToHaves[index];
                } catch (e) {}
                return _buildRow(
                  context: context,
                  index: index,
                  firstString: mustHave,
                  secondString: niceToHave,
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildRow({
    @required BuildContext context,
    int index = -1,
    @required String firstString,
    @required String secondString,
    bool isHeader = false,
  }) {
    final style = isHeader
        ? GoogleFonts.oswald(fontWeight: FontWeight.w500)
        : GoogleFonts.roboto(
            fontSize: 13.0,
            color: index % 2 != 0
                ? ColorPalette.evenItemColor
                : ColorPalette.oddItemColor,
          );

    if (isHeader) {
      firstString = firstString.toUpperCase();
      secondString = secondString.toUpperCase();
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              firstString,
              style: style,
            ),
          ),
          HorizontalSpacer(24.0),
          Expanded(
            child: Text(
              secondString,
              style: style,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalDivider() {
    return Positioned.fill(
      child: Row(children: [
        Expanded(child: Container()),
        VerticalDivider(
          width: 1,
          color: Colors.black12,
        ),
        Expanded(child: Container()),
      ],),
    );
  }
}

class MvpSlideEditWidget extends StatefulWidget {
  final MinimumViableProductSlide mvpSlide;

  MvpSlideEditWidget(this.mvpSlide);

  @override
  _MvpSlideEditWidgetState createState() => _MvpSlideEditWidgetState();
}

class _MvpSlideEditWidgetState extends State<MvpSlideEditWidget> {
  Repository _repository;
  final _allItems = List<LabeledBooleanList>();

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
    final mustHaveTitle = I18n.of(context).mvpSlideMustHaveLabel;
    final niceToHaveTitle = I18n.of(context).mvpSlideNiceToHaveLabel;
    final dividerOffset = (MediaQuery.of(context).size.width - 20) / 2;
    final textFieldPadding = 8.0;
    return EditableNameAndContentFrame(
      slide: widget.mvpSlide,
      child: Column(
        children: [
          VerticalSpacer(28.0),
          Stack(
            children: [
              _buildSeparator(dividerOffset),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 48.0 + textFieldPadding),
                        child: Text(
                          mustHaveTitle.toUpperCase(),
                          style: GoogleFonts.oswald(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          left: dividerOffset + arrowSize + textFieldPadding,
                        ),
                        child: Text(
                          niceToHaveTitle.toUpperCase(),
                          style: GoogleFonts.oswald(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: Icon(
                      PppIcons.ui_row_add,
                      color: ColorPalette.accentColor,
                    ),
                    onPressed: () => _addItem(),
                  ),
                  // TODO: use ReorderableListview when they fix it
                  // https://github.com/flutter/flutter/issues/25789
                  ReorderableColumn(
                    scrollController: ScrollController(),
                    onReorder: (int oldIndex, int newIndex) {
                      widget.mvpSlide.move(
                          from: oldIndex,
                          to: newIndex > oldIndex ? newIndex + 1 : newIndex);
                      _repository.updateSlideDataOf(widget.mvpSlide);
                      setState(() {
                        _loadItems();
                      });
                    },
                    children: _buildTiles(dividerOffset),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSeparator(double dividerOffset) {
    return Positioned.fill(
      child: Row(
        children: [
          Container(
            width: dividerOffset,
          ),
          VerticalDivider(
            width: 1,
            color: Colors.black12,
          ),
        ],
      ),
    );
  }

  List<Widget> _buildTiles(double dividerOffset) {
    final tiles = List<Widget>();
    _allItems.asMap().forEach((index, lbl) {
      tiles.add(
        Column(
          key: Key('$index'),
          children: [
            Dismissible(
              direction: DismissDirection.endToStart,
              background: PppDismissibleBackground(),
              key: Key('$index'),
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  lbl.setValueAt(0, !lbl.values[0]);
                  _repository
                      .updateSlideDataOf(widget.mvpSlide)
                      .then((value) => _loadItems(shouldSetState: true));
                },
                child: EditableMvpTile(lbl, dividerOffset),
              ),
              onDismissed: (_) {
                widget.mvpSlide.deleteAt(index);
                _repository
                    .updateSlideDataOf(widget.mvpSlide)
                    .then((value) => _loadItems());
              },
            ),
            index < _allItems.length - 1
                ? Divider(
                    color: Colors.black12,
                    height: 1,
                  )
                : Container(),
          ],
        ),
      );
    });
    return tiles;
  }

  void _loadItems({bool shouldSetState = false}) {
    _allItems.clear();
    widget.mvpSlide.all.asMap().forEach(
          (index, mvpItem) => _allItems.add(
            LabeledBooleanList(
              label: mvpItem.what,
              booleans: [mvpItem.isMustHave],
            )..addListener(
                () {
                  widget.mvpSlide.changeAt(index, _allItems[index].label);
                  _allItems[index].values[0] == true
                      ? widget.mvpSlide.makeMustHaveAt(index)
                      : widget.mvpSlide.makeOptionalAt(index);
                  _repository.updateSlideDataOf(widget.mvpSlide);
                },
              ),
          ),
        );
    if (shouldSetState) {
      setState(() {});
    }
  }

  void _addItem() {
    setState(() {
      widget.mvpSlide.add('', true);
      // we want the new one at the top :)
      int lastIndex = widget.mvpSlide.all.length - 1;
      widget.mvpSlide.move(from: lastIndex, to: 0);
      _repository.updateSlideDataOf(widget.mvpSlide);
      _loadItems();
    });
  }
}

class EditableMvpTile extends StatefulWidget {
  final LabeledBooleanList item;
  final double dividerOffset;

  EditableMvpTile(this.item, this.dividerOffset, {Key key}) : super(key: key);

  @override
  _EditableMvpTileState createState() => _EditableMvpTileState();
}

class _EditableMvpTileState extends State<EditableMvpTile> {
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
    final screenWidth = MediaQuery.of(context).size.width;
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Icon(PppIcons.ui_reorder),
        ),
        Expanded(
          child: Container(
            child: widget.item.values[0] == true
                ? Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      decoration: InputDecoration.collapsed(
                        hintText: 'hintText',
                        hintStyle: GoogleFonts.roboto(
                            color: ColorPalette.editableHintColor),
                      ),
                      enableSuggestions: false,
                      autocorrect: false,
                      textAlign: TextAlign.start,
                      controller: _textController,
                      focusNode: _focusNode,
                      onChanged: (text) => widget.item.label = text,
                      style: GoogleFonts.roboto(
                        fontSize: 14.0,
                        color: ColorPalette.accentColor,
                      ),
                    ),
                  )
                : Container(),
          ),
        ),
        widget.item.values[0] == false
            ? Icon(
                Icons.arrow_back_ios,
                size: arrowSize,
                color: ColorPalette.accentColor,
              )
            : HorizontalSpacer(arrowSize),
        widget.item.values[0] == true
            ? Icon(
                Icons.arrow_forward_ios,
                size: arrowSize,
                color: ColorPalette.accentColor,
              )
            : HorizontalSpacer(arrowSize),
        Container(
          width: screenWidth -
              widget.dividerOffset -
              kHorizontalContentPadding * 2 -
              arrowSize,
          child: widget.item.values[0] == false
              ? Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    decoration: InputDecoration.collapsed(
                      hintText: 'hintText',
                      hintStyle: GoogleFonts.roboto(
                          color: ColorPalette.editableHintColor),
                    ),
                    enableSuggestions: false,
                    autocorrect: false,
                    textAlign: TextAlign.start,
                    controller: _textController,
                    focusNode: _focusNode,
                    onChanged: (text) => widget.item.label = text,
                    style: GoogleFonts.roboto(
                      fontSize: 14.0,
                      color: ColorPalette.accentColor,
                    ),
                  ),
                )
              : Container(),
        ),
      ],
    );
  }
}
