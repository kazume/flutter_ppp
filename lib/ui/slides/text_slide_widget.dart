import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/text_slide.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';

class TextSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is TextSlide) return TextSlideEditWidget(slide);
    return ErrorContainer('Slide is not of type TextSlide');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    return Scaffold(
      appBar: PppAppBar(),
      body: ErrorContainer('InfoWidget for type Text not yet implemented'),
    );
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      title: getDefaultName(context),
      iconData: PppIcons.add_slide_text,
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is TextSlide) return TextSlideWidget(slide);
    return ErrorContainer('Slide is not of type TextSlide');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context)!.textSlideDefaultName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context)!.textSlideEditHint.toLowerCase();
  }
}

class TextSlideWidget extends StatelessWidget {
  final TextSlide textSlide;

  TextSlideWidget(this.textSlide);

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(slide: textSlide);
  }
}

class TextSlideEditWidget extends StatelessWidget {
  final TextSlide textSlide;

  TextSlideEditWidget(this.textSlide);

  @override
  Widget build(BuildContext context) {
    return EditableNameAndContentFrame(slide: textSlide);
  }
}
