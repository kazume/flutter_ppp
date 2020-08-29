import 'package:flutter/material.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/slides/chart_slide_widget.dart';
import 'package:ppp/ui/slides/donut_slide_widget.dart';
import 'package:ppp/ui/slides/draft/checklist_slide_widget.dart';
import 'package:ppp/ui/slides/draft/images_slide_widget.dart';
import 'package:ppp/ui/slides/draft/minimum_viable_product_slide_widget.dart';
import 'package:ppp/ui/slides/draft/personas_slide_widget.dart';
import 'package:ppp/ui/slides/draft/swot_analysis_slide_widget.dart';
import 'package:ppp/ui/slides/draft/timeline_slide_widget.dart';
import 'package:ppp/ui/slides/funnel_slide_widget.dart';
import 'package:ppp/ui/slides/text_slide_widget.dart';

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
    @required BuildContext context,
    @required SlideType type,
  }) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(type);
    return slideWidgetBuilder.getDefaultName(context);
  }

  static String getEditHintFor({
    @required BuildContext context,
    @required SlideType type,
  }) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(type);
    return slideWidgetBuilder.getEditHint(context);
  }

  static Widget getEditWidgetFor({@required Slide slide}) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(slide?.type);
    return slideWidgetBuilder.buildEditWidget(slide);
  }

  static Widget getInfoWidgetFor({
    @required BuildContext context,
    @required SlideType type,
  }) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(type);
    return slideWidgetBuilder.buildInfoWidget(context);
  }

  static Widget getSummaryWidgetFor({
    @required BuildContext context,
    @required SlideType type,
    @required VoidCallback onTap,
  }) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(type);
    return slideWidgetBuilder.buildSummaryWidget(context, onTap);
  }

  static Widget getWidgetFor({@required Slide slide}) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(slide?.type);
    return slideWidgetBuilder.buildWidget(slide);
  }

  static SlideWidgetBuilder _getSlideWidgetBuilder(SlideType type) {
    switch (type) {
      case SlideType.Text:
        return TextSlideWidgetBuilder();
      case SlideType.Chart:
        return ChartSlideWidgetBuilder();
      case SlideType.Images:
        return ImagesSlideWidgetBuilder();
      case SlideType.Donut:
        return DonutSlideWidgetBuilder();
      case SlideType.Funnel:
        return FunnelSlideWidgetBuilder();
      case SlideType.Checklist:
        return ChecklistSlideWidgetBuilder();
      case SlideType.Personas:
        return PersonasSlideWidgetBuilder();
      case SlideType.Timeline:
        return TimelineSlideWidgetBuilder();
      case SlideType.MinimumViableProduct:
        return MinimumViableProductSlideWidgetBuilder();
      case SlideType.SwotAnalysis:
        return SwotAnalysisSlideWidgetBuilder();
      default:
        return DefaultSlideWidgetBuilder(type: type);
    }
  }
}

/// Default Strategy implementation
class DefaultSlideWidgetBuilder implements SlideWidgetBuilder {
  final SlideType type;

  DefaultSlideWidgetBuilder({this.type});

  @override
  Widget buildEditWidget(Slide slide) {
    return ErrorContainer('DefaultEditWidget for type $type');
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
    return ErrorContainer('DefaultWidget for type $type');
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
