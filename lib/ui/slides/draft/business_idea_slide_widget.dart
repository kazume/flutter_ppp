import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/business_idea_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';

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
      slide: slide,
      child: Padding(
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
      ),
    );
  }
}

class BusinessIdeaEditWidget extends StatelessWidget {
  final BusinessIdeaSlide slide;

  BusinessIdeaEditWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return Container();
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
              VerticalSpacer(12.0),
              Text(
                question,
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
