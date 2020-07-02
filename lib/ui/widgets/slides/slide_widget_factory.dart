import 'package:flutter/material.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/ui/widgets/slides/text_slide_widget_builder.dart';

class SlideWidgetFactory {
  static Widget getSummaryWidgetFor({SlideType type}) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(type);
    return slideWidgetBuilder.buildSummaryWidget();
  }

  static Widget getInfoWidgetFor({SlideType type}) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(type);
    return slideWidgetBuilder.buildInfoWidget();
  }

  static Widget getWidgetFor({Slide slide}) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(slide?.type);
    return slideWidgetBuilder.buildWidget(slide);
  }

  static Widget getEditWidgetFor({Slide slide}) {
    final buildStrategy = _getSlideWidgetBuilder(slide?.type);
    return buildStrategy.buildEditWidget(slide);
  }

  static SlideWidgetBuilder _getSlideWidgetBuilder(SlideType type) {
    switch (type) {
      case SlideType.Text:
        return TextSlideWidgetBuilder();
      default:
        return DefaultSlideWidgetBuilder(type: type);
    }
  }
}

/// build strategy interface
abstract class SlideWidgetBuilder {
  Widget buildWidget(Slide slide);

  Widget buildEditWidget(Slide slide);

  Widget buildInfoWidget();

  Widget buildSummaryWidget();
}

/// Default Strategy implementation
class DefaultSlideWidgetBuilder implements SlideWidgetBuilder {
  final SlideType type;

  DefaultSlideWidgetBuilder({this.type});

  @override
  Widget buildWidget(Slide slide) {
    return Stack(
      children: <Widget>[
        Placeholder(),
        Align(
          child: Text('Widget\n\n$type'),
        )
      ],
    );
  }

  @override
  Widget buildEditWidget(Slide slide) {
    return Stack(
      children: <Widget>[
        Placeholder(),
        Align(
          child: Text('EditWidget\n\n${slide.type}'),
        )
      ],
    );
    ;
  }

  @override
  Widget buildSummaryWidget() {
    return Placeholder();
  }

  @override
  Widget buildInfoWidget() {
    return Stack(
      children: <Widget>[
        Placeholder(),
        Align(
          alignment: Alignment.center,
          child: Text('InfoWidget\n\n\n$type'),
        )
      ],
    );
  }
}
