
import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/business_idea_slide.dart';
import 'package:ppp/ui/common/error_container.dart';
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
    return Container();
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

