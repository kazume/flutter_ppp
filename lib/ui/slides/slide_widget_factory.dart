import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/slides/chart_slide_widget.dart';
import 'package:ppp/ui/slides/checklist_slide_widget.dart';
import 'package:ppp/ui/slides/donut_slide_widget.dart';
import 'package:ppp/ui/slides/draft/business_plan_slide_widget.dart';
import 'package:ppp/ui/slides/draft/journey_slide_widget.dart';
import 'package:ppp/ui/slides/draft/swot_analysis_slide_widget.dart';
import 'package:ppp/ui/slides/funnel_slide_widget.dart';
import 'package:ppp/ui/slides/images_slide_widget.dart';
import 'package:ppp/ui/slides/mvp_slide_widget.dart';
import 'package:ppp/ui/slides/personas_slide_widget.dart';
import 'package:ppp/ui/slides/table_slide_widget.dart';
import 'package:ppp/ui/slides/text_slide_widget.dart';
import 'package:ppp/ui/slides/timeline_slide_widget.dart';

/// build strategy interface
abstract class SlideWidgetBuilder {
  Widget buildEditWidget(Slide slide);

  Widget buildInfoWidget(BuildContext context);

  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide);

  Widget buildWidget(Slide slide);

  String getDefaultName(BuildContext context);

  String getEditHint(BuildContext context);
}

class SlideWidgetFactory {
  static String getDefaultNameFor({
    required BuildContext context,
    required SlideType type,
  }) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(type);
    return slideWidgetBuilder.getDefaultName(context);
  }

  static String getEditHintFor({
    required BuildContext context,
    required SlideType type,
  }) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(type);
    return slideWidgetBuilder.getEditHint(context);
  }

  static Widget getEditWidgetFor({required Slide slide}) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(slide.type);
    return slideWidgetBuilder.buildEditWidget(slide);
  }

  static Widget getInfoWidgetFor({
    required BuildContext context,
    required SlideType type,
  }) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(type);
    return slideWidgetBuilder.buildInfoWidget(context);
  }

  static Widget getSummaryWidgetFor({
    required BuildContext context,
    required SlideType type,
    required VoidCallback onTap,
  }) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(type);
    return slideWidgetBuilder.buildSummaryWidget(context, onTap);
  }

  static Widget getWidgetFor({required Slide slide}) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(slide.type);
    return slideWidgetBuilder.buildWidget(slide);
  }

  static SlideWidgetBuilder _getSlideWidgetBuilder(SlideType type) {
    switch (type) {
      case SlideType.Text:
        return TextSlideWidgetBuilder();
      case SlideType.Chart:
        return ChartSlideWidgetBuilder();
      case SlideType.Donut:
        return DonutSlideWidgetBuilder();
      case SlideType.Funnel:
        return FunnelSlideWidgetBuilder();
      case SlideType.Checklist:
        return ChecklistSlideWidgetBuilder();
      case SlideType.MinimumViableProduct:
        return MvpSlideWidgetBuilder();
      case SlideType.Personas:
        return PersonasSlideWidgetBuilder();
      case SlideType.Timeline:
        return TimelineSlideWidgetBuilder();
      case SlideType.Table:
        return TableSlideWidgetBuilder();
      case SlideType.SwotAnalysis:
        return SwotAnalysisSlideWidgetBuilder();
      case SlideType.Images:
        return ImagesSlideWidgetBuilder();
      case SlideType.BusinessIdeaPlan:
        return BusinessIdeaSlideWidgetBuilder();
      case SlideType.Journey:
        return JourneySlideWidgetBuilder();
      case SlideType.Bars:
    }
    return DefaultSlideWidgetBuilder(type: type);
  }
}

/// Default Strategy implementation
class DefaultSlideWidgetBuilder implements SlideWidgetBuilder {
  final SlideType? type;

  DefaultSlideWidgetBuilder({this.type});

  @override
  Widget buildEditWidget(Slide slide) {
    return OliverNotImplementedFacepalm();
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    return ErrorContainer('DefaultInfoWidget for type $type');
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return ErrorContainer('DefaultSummaryWidget for type $type');
  }

  @override
  Widget buildWidget(Slide slide) {
    return OliverNotImplementedNett();
    //return ErrorContainer('DefaultWidget for type $type');
  }

  @override
  String getDefaultName(BuildContext context) {
    return 'default name';
  }

  @override
  String getEditHint(BuildContext context) {
    return 'edit hints';
  }
}

class OliverNotImplementedNett extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(
          left: 50.0,
          right: 50.0,
          bottom: 100.0,
        ),
        child: Text(
          'Your version of PPP does not (yet) support this slide type!',
          style: GoogleFonts.oswald(),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class OliverNotImplementedFacepalm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 60.0),
        child: Text(
          '🤦🏻‍♂️',
          style: TextStyle(fontSize: 60.0),
        ),
      ),
    );
  }
}
