import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/minimum_viable_product_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/common/value_holders.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/empty_state.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:ppp/ui/styles.dart';
import 'package:reorderables/reorderables.dart';

const arrowSize = 18.0;
const iconButtonSize = 48.0;
const textPadding = 12.0;

class MvpSlideWidgetBuilder extends SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is MinimumViableProductSlide) {
      return MvpSlideEditWidget(slide);
    }
    return ErrorContainer('slide is not of type \'MVP\'');
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      sortOrder: 9,
      semanticsLabel: getDefaultName(context),
      assetPath: 'assets/svg/mvp.svg',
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
      showContent: mvpSlide.all.isNotEmpty,
      child: mvpSlide.all.isNotEmpty
          ? Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: kHorizontalContentPadding,
              ),
              child: _buildChild(context),
            )
          : EmptySlideContent(),
    );
  }

  Widget _buildChild(BuildContext context) {
    final mustHaves = mvpSlide.mustHaves;
    final niceToHaves = mvpSlide.niceToHaves;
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
                String? mustHave = '';
                try {
                  mustHave = mustHaves[index];
                } catch (e) {}
                String? niceToHave = '';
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
    required BuildContext context,
    int index = -1,
    required String? firstString,
    required String? secondString,
    bool isHeader = false,
  }) {
    final style = isHeader
        ? GoogleFonts.oswald(fontWeight: FontWeight.w500)
        : GoogleFonts.roboto(
            fontSize: robotoStandardFontSize,
            color: index % 2 == 0
                ? ColorPalette.primaryTextColor
                : ColorPalette.alternateRowTextColor,
          );

    if (isHeader) {
      firstString = firstString!.toUpperCase();
      secondString = secondString!.toUpperCase();
    }
    return Padding(
      padding: isHeader
          ? EdgeInsets.only(bottom: 8.0)
          : EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              firstString!,
              style: style,
            ),
          ),
          HorizontalSpacer(24.0),
          Expanded(
            child: Text(
              secondString!,
              style: style,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalDivider() {
    return Positioned.fill(
      child: Row(
        children: [
          Expanded(child: Container()),
          VerticalDivider(
            width: 1,
            color: ColorPalette.dividerColor,
          ),
          Expanded(child: Container()),
        ],
      ),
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
  final _allItems = <LabeledBooleanList>[];
  final _controller = ScrollController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadItems();
  }

  @override
  Widget build(BuildContext context) {
    return SliverEditableNameAndContentFrame(
      slide: widget.mvpSlide,
      controller: _controller,
      slivers: [
        SliverList(
          delegate: SliverChildListDelegate([_buildTitleRow()]),
        ),
        ReorderableSliverList(
          delegate: ReorderableSliverChildListDelegate(_buildItemRows()),
          onReorder: (int oldIndex, int newIndex) {
            widget.mvpSlide.move(from: oldIndex, to: newIndex);
            setState(() {
              _loadItems();
            });
          },
        ),
      ],
      sliverFillRemaining: _buildAddItemIcon(),
    );
  }

  Widget _buildTitleRow() {
    final mustHaveTitle = I18n.of(context).mvpSlideMustHaveLabel;
    final niceToHaveTitle = I18n.of(context).mvpSlideNiceToHaveLabel;
    return IntrinsicHeight(
      child: Row(
        children: [
          HorizontalSpacer(kHorizontalContentPadding + 34.0),
          Expanded(
            child: Text(
              mustHaveTitle.toUpperCase(),
              style: GoogleFonts.oswald(
                fontSize: oswaldStandardFontSize,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Container(
            width: arrowSize,
            child: VerticalDivider(
              thickness: 0.8,
              color: ColorPalette.accentColor,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: textPadding),
              child: Text(
                niceToHaveTitle.toUpperCase(),
                style: GoogleFonts.oswald(
                  fontSize: oswaldStandardFontSize,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          HorizontalSpacer(kHorizontalContentPadding),
        ],
      ),
    );
  }

  Widget _buildAddItemIcon() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        HorizontalSpacer(kHorizontalContentPadding + 34.0),
        Expanded(child: Container()),
        IconButton(
          icon: Icon(
            PppIcons.ui_row_add,
            color: ColorPalette.accentColor,
          ),
          onPressed: () => _addItem(),
        ),
        Expanded(child: Container()),
        HorizontalSpacer(kHorizontalContentPadding),
      ],
    );
  }

  List<Widget> _buildItemRows() {
    return _allItems
        .asMap()
        .map((index, lbl) => MapEntry(index, _buildRow(index, lbl)))
        .values
        .toList();
  }

  Widget _buildRow(int index, LabeledBooleanList lbl) {
    return Column(
      key: Key('$index'),
      children: [
        Dismissible(
          key: UniqueKey(),
          //direction: DismissDirection.endToStart,
          background: PppDismissibleBackground(),
          secondaryBackground: PppDismissibleBackground(
            direction: DismissDirection.startToEnd,
          ),
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              lbl.setValueAt(0, !lbl.values[0]);
              _loadItems(shouldSetState: true);
            },
            child: EditableMvpTile(lbl),
          ),
          onDismissed: (_) {
            widget.mvpSlide.deleteAt(index);
            _loadItems(shouldSetState: true);
          },
        ),
        index < _allItems.length - 1
            ? Padding(
                padding: const EdgeInsets.only(
                  left: kHorizontalContentPadding + 34.0,
                  right: kHorizontalContentPadding,
                ),
                child: Divider(
                  color: ColorPalette.dividerColor,
                  height: 1,
                ),
              )
            : Container(),
      ],
    );
  }

  void _loadItems({bool shouldSetState = false}) {
    _allItems.clear();
    widget.mvpSlide.all.asMap().forEach(
          (index, mvpItem) => _allItems.add(
            LabeledBooleanList(
              label: mvpItem.what ?? '',
              booleans: [mvpItem.isMustHave],
            )..addListener(
                () {
                  widget.mvpSlide.changeAt(index, _allItems[index].label);
                  _allItems[index].values[0] == true
                      ? widget.mvpSlide.makeMustHaveAt(index)
                      : widget.mvpSlide.makeOptionalAt(index);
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
      _loadItems();
    });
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
}

class EditableMvpTile extends StatefulWidget {
  final LabeledBooleanList item;

  EditableMvpTile(this.item, {Key? key}) : super(key: key);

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
    final bool isMustHave = widget.item.values[0];
    return IntrinsicHeight(
      child: Row(
        children: [
          HorizontalSpacer(kHorizontalContentPadding),
          Padding(
            padding: const EdgeInsets.only(
              top: 12.0,
              bottom: 12.0,
              right: 16.0,
            ),
            child: Icon(
              PppIcons.ui_reorder,
              size: 18.0,
            ),
          ),
          Expanded(
            child: isMustHave ? Padding(
              padding: const EdgeInsets.only(
                right: textPadding,
              ),
              child: _buildTextField(),
            ) : Container(),
          ),
          Stack(
            children: [
              Container(
                //height: oswaldStandardFontSize + 24,
                width: arrowSize,
                child: VerticalDivider(
                  thickness: 0.8,
                  color: ColorPalette.accentColor,
                ),
              ),
              Positioned.fill(
                child: Align(
                  alignment: Alignment.center,
                  child: Container(
                    // make the vertical divider disappear behind the arrows
                    color: ColorPalette.secondaryScaffoldBackgroundColor,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: !isMustHave
                          ? RotatedBox(
                              quarterTurns: 2,
                              child: Icon(
                                Icons.arrow_forward_ios,
                                size: arrowSize,
                                color: ColorPalette.accentColor,
                              ),
                            )
                          : Icon(
                              Icons.arrow_forward_ios,
                              size: arrowSize,
                              color: ColorPalette.accentColor,
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: !isMustHave ? Padding(
              padding: const EdgeInsets.only(
                left: textPadding,
              ),
              child: _buildTextField(),
            ) : Container(),
          ),
          HorizontalSpacer(kHorizontalContentPadding),
        ],
      ),
    );
  }

  Widget _buildTextField() {
    return TextField(
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(vertical: 16.0),
        border: InputBorder.none,
        focusedBorder: InputBorder.none,
        enabledBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        isDense: true,
        hintText: I18n.of(context).mvpSlideHintText,
        hintStyle: editableRobotoStyle,
      ),
      enableSuggestions: true,
      textCapitalization: TextCapitalization.sentences,
      textAlign: TextAlign.start,
      controller: _textController,
      focusNode: _focusNode,
      onChanged: (text) => widget.item.label = text,
      style: editableRobotoStyle,
      maxLines: null,
      textInputAction: TextInputAction.done,
    );
  }
}
