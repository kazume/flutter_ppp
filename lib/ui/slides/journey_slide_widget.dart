import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/journey_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/customer_journey.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';
import 'package:reorderables/reorderables.dart';

class JourneySlideWidgetBuilder extends SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is JourneySlide) {
      return JourneySlideEditWidget(slide);
    }
    return ErrorContainer('Slide is not of type JourneySlide');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    throw UnimplementedError();
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      title: getDefaultName(context),
      iconData: PppIcons.add_slide_journey,
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is JourneySlide) {
      return JourneySlideWidget(slide);
    }
    return ErrorContainer('Slide is not of type Journey');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).journeySlideDefaultName;
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).journeySlideEditHint;
  }
}

class JourneySlideWidget extends StatelessWidget {
  final JourneySlide slide;

  const JourneySlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(
      showContent: false,
      slide: slide,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: kHorizontalContentPadding,
        ),
        child: CustomerJourney(
          titleList: slide.tableRows.map((e) => e.header).toList(),
          contentList: slide.tableRows.map((e) => e.content).toList(),
        ),
      ),
    );
  }
}

class JourneySlideEditWidget extends StatefulWidget {
  final JourneySlide slide;

  const JourneySlideEditWidget(this.slide);

  @override
  _JourneySlideEditWidgetState createState() => _JourneySlideEditWidgetState();
}

class _JourneySlideEditWidgetState extends State<JourneySlideEditWidget> {
  late final _repository = Provider.of<Repository>(context, listen: false);

  @override
  Widget build(BuildContext context) {
    return EditableNameAndContentFrame(
      showContent: false,
      slide: widget.slide,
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
                widget.slide.move(from: oldIndex, to: newIndex);
                _repository.updateSlideDataOf(widget.slide);
                setState(() {
                  //_loadItems();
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
    widget.slide.tableRows.asMap().forEach((index, lbl) {
      tiles.add(
        Dismissible(
          onDismissed: (_) {
            widget.slide.tableRows.removeAt(index);
            _repository.updateSlideDataOf(widget.slide);
            setState(() {});
          },
          direction: DismissDirection.endToStart,
          background: PppDismissibleBackground(),
          key: UniqueKey(),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: kHorizontalContentPadding,
            ),
            child: EditableJourneyEntry(
              key: Key(index.toString()),
              slide: widget.slide,
              index: index,
            ),
          ),
        ),
      );
    });
    return tiles;
  }

  void _addItem() {
    widget.slide.add('', '');
    _repository
        .updateSlideDataOf(widget.slide)
        .then((value) => setState(() {}));
  }
}

class EditableJourneyEntry extends StatefulWidget {
  final JourneySlide slide;
  final int index;
  final Key? key;

  EditableJourneyEntry({
    required this.slide,
    required this.index,
    this.key,
  }) : super(key: key);

  @override
  State<EditableJourneyEntry> createState() => _EditableJourneyEntryState();
}

class _EditableJourneyEntryState extends State<EditableJourneyEntry> {
  late final _repository = Provider.of<Repository>(context, listen: false);
  late final _questionController = TextEditingController()
    ..text = widget.slide.tableRows.map((e) {
      return e.header;
    }).elementAt(widget.index);
  late final _questionFocusNode = FocusNode()
    ..selectAllOnFocus(_questionController);
  late final _answerController = TextEditingController()
    ..text = widget.slide.tableRows.map((e) {
          return e.content;
        }).elementAt(widget.index) ??
        '';
  late final _answerFocusNode = FocusNode()
    ..selectAllOnFocus(_answerController);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 14.0, bottom: 32.0),
          child: Icon(PppIcons.ui_reorder, size: 20.0),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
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
                  hintText: I18n.of(context).journeySlideDefaultQuestion,
                  hintStyle:
                      GoogleFonts.oswald(color: ColorPalette.editableHintColor),
                ),
                textCapitalization: TextCapitalization.sentences,
                enableSuggestions: false,
                autocorrect: false,
                maxLines: null,
                textInputAction: TextInputAction.done,
                //textAlign: TextAlign.start,
                controller: _questionController,
                focusNode: _questionFocusNode,
                onChanged: (text) {
                  widget.slide.changeTitleAt(widget.index, text);
                  _repository.updateSlideDataOf(widget.slide);
                },
                style: GoogleFonts.oswald(
                  fontSize: oswaldStandardFontSize,
                  color: ColorPalette.accentColor,
                ),
              ),
              VerticalSpacer(8.0),
              TextField(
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
                  hintText: I18n.of(context).journeySlideDefaultAnswer,
                  hintStyle:
                      GoogleFonts.roboto(color: ColorPalette.editableHintColor),
                ),
                textCapitalization: TextCapitalization.sentences,
                enableSuggestions: false,
                autocorrect: false,
                maxLines: null,
                textInputAction: TextInputAction.done,
                //textAlign: TextAlign.start,
                controller: _answerController,
                focusNode: _answerFocusNode,
                onChanged: (text) {
                  widget.slide.changeContentAt(widget.index, text);
                  _repository.updateSlideDataOf(widget.slide);
                },
                style: GoogleFonts.roboto(
                  fontSize: robotoStandardFontSize,
                  color: ColorPalette.accentColor,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: ColorPalette.dividerColor,
                      ),
                    ),
                    Expanded(
                      child: Container(),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
