import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/business_idea_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_buttons.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';

class BusinessIdeaSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is BusinessIdeaSlide) {
      return BusinessIdeaEditWidget(slide);
    }
    return ErrorContainer('Slide is not of type BusinessIdeaSlide');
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
      iconData: PppIcons.add_slide_businessplan,
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is BusinessIdeaSlide) {
      return BusinessIdeaWidget(slide);
    }
    return ErrorContainer('Slide is not of type BusinessIdeaSlide');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).businessIdeaSlideDefaultName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).businessIdeaSlideEditHint.toLowerCase();
  }
}

class BusinessIdeaWidget extends StatelessWidget {
  final BusinessIdeaSlide slide;

  BusinessIdeaWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(
      showContent: false,
      slide: slide,
      child: !_areAllAnswersEmpty()
          ? Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: kHorizontalContentPadding,
              ),
              child: ColumnBuilder(
                crossAxisAlignment: CrossAxisAlignment.start,
                itemBuilder: (context, index) {
                  return BusinessIdeaEntry(
                    question: slide.questions[index],
                    answer: slide.answers[index],
                  );
                },
                itemCount: slide.questions.length,
              ),
            )
          : SizedBox(
              height: MediaQuery.of(context).size.height / 2,
              child: EmptyStateIconButton(),
            ),
    );
  }

  bool _areAllAnswersEmpty() {
    bool empty = true;
    for (var answer in slide.answers) {
      if (answer != null && answer.isNotEmpty) {
        empty = false;
      }
    }
    return empty;
  }
}

class BusinessIdeaEditWidget extends StatelessWidget {
  final BusinessIdeaSlide slide;

  BusinessIdeaEditWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return EditableNameAndContentFrame(
      slide: slide,
      showContent: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: kHorizontalContentPadding,
        ),
        child: ColumnBuilder(
          itemCount: slide.questions.length,
          itemBuilder: (context, index) {
            return EditableBusinessIdeaEntry(slide: slide, index: index);
          },
        ),
      ),
    );
  }
}

class BusinessIdeaEntry extends StatelessWidget {
  final String question;
  final String? answer;

  BusinessIdeaEntry({required this.question, this.answer});

  @override
  Widget build(BuildContext context) {
    return answer != null && answer!.isNotEmpty
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                question,
                style: GoogleFonts.oswald(
                  fontSize: oswaldStandardFontSize,
                ),
              ),
              VerticalSpacer(8.0),
              Text(
                answer!,
                style: GoogleFonts.roboto(
                  fontSize: robotoStandardFontSize,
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
          )
        : Container();
  }
}

class EditableBusinessIdeaEntry extends StatefulWidget {
  final BusinessIdeaSlide slide;
  final int index;

  EditableBusinessIdeaEntry({required this.slide, required this.index});

  @override
  State<EditableBusinessIdeaEntry> createState() =>
      _EditableBusinessIdeaEntryState();
}

class _EditableBusinessIdeaEntryState extends State<EditableBusinessIdeaEntry> {
  late final _answerController = TextEditingController()
    ..text = widget.slide.answers.elementAt(widget.index) ?? '';
  late final _answerFocusNode = FocusNode()
    ..selectAllOnFocus(_answerController);
  late final _repository = Provider.of<Repository>(context, listen: false);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.slide.questions[widget.index],
          style: GoogleFonts.oswald(
            fontSize: oswaldStandardFontSize,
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
            hintText: I18n.of(context).businessIdeaSlideDescriptionHint,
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
            widget.slide.changeAnswerAt(widget.index, text);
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
    );
  }
}
