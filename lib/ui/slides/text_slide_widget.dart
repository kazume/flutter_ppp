import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/text_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/name_and_content_frame.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';

class TextSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildWidget(Slide slide) {
    if (slide is TextSlide) return TextSlideWidget(slide);
    return ErrorContainer('Slide is not of type TextSlide');
  }

  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is TextSlide) return TextSlideEditWidget(slide);
    return ErrorContainer('Slide is not of type TextSlide');
  }

  @override
  Widget buildSummaryWidget(BuildContext context) {
    return SummaryWidget(
      title: I18n.of(context).defaultTextSlideName.toUpperCase(),
      iconData: PppIcons.add_slide_text,
    );
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    return ErrorContainer('InfoWidget for TextSlide not yet implemented');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).defaultTextSlideName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return 'edit hint';
  }
}

class TextSlideWidget extends StatelessWidget {
  final TextSlide textSlide;

  TextSlideWidget(this.textSlide);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              textSlide.name?.toUpperCase() ?? 'unexpected',
              style: GoogleFonts.oswald(
                fontSize: 22.0,
                fontWeight: FontWeight.w300,
                color: ColorPalette.primaryTextColor,
              ),
            ),
            VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
            Text(
              textSlide.content ?? I18n.of(context).defaultTextSlideContent,
              style: GoogleFonts.roboto(
                fontSize: 13.0,
                color: ColorPalette.secondaryTextColor,
                height: 2.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TextSlideEditWidget extends StatelessWidget {
  final TextSlide textSlide;

  TextSlideEditWidget(this.textSlide);

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(slide: textSlide);
  }
}
