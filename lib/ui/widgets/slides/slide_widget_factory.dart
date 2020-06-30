import 'package:flutter/material.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/ui/widgets/slides/text_slide_widget_builder.dart';

class SlideWidgetFactory {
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
        return DefaultSlideWidgetBuilder();
    }
  }
}

/// build strategy interface
abstract class SlideWidgetBuilder {
  Widget buildWidget(Slide slide);

  Widget buildEditWidget(Slide slide);
}

/// Default Strategy implementation
class DefaultSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildWidget(Slide slide) {
    return Stack(children: <Widget>[
      Placeholder(),
      Align(
        child: Text('${slide.type}'),
      )
    ]);
  }

  @override
  Widget buildEditWidget(Slide slide) {
    return Placeholder();
  }
}
