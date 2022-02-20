import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/journey_slide.dart';
import 'package:ppp/ui/common/error_container.dart';

import 'package:ppp/ui/slides/slide_widget_factory.dart';

class JourneySlideWidgetBuilder extends SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is JourneySlide) {
      return JourneySlideEditWidget(slide);
    }
    return ErrorContainer('Slide is not of type TimelineSlide');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    throw UnimplementedError();
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    // TODO: implement buildSummaryWidget
    throw UnimplementedError();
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
    return Container();
  }
}

class JourneySlideEditWidget extends StatefulWidget {
  final JourneySlide journeySlide;

  const JourneySlideEditWidget(this.journeySlide);

  @override
  _JourneySlideEditWidgetState createState() => _JourneySlideEditWidgetState();
}

class _JourneySlideEditWidgetState extends State<JourneySlideEditWidget> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
