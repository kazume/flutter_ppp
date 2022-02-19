
import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/business_plan_slide.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';

class BusinessPlanSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is BusinessPlanSlide) {
      return BusinessPlanEditWidget(slide);
    }
    return ErrorContainer('Slide is not of type BusinessPlanSlide');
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
    if (slide is BusinessPlanSlide) {
      return BusinessPlanWidget(slide);
    }
    return ErrorContainer('Slide is not of type BusinessPlanSlide');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).businessPlanSlideDefaultName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).businessPlanSlideEditHint.toLowerCase();
  }

}

class BusinessPlanWidget extends StatelessWidget {
  final BusinessPlanSlide slide;

  BusinessPlanWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class BusinessPlanEditWidget extends StatelessWidget {
  final BusinessPlanSlide slide;

  BusinessPlanEditWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

