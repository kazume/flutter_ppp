import 'package:flutter/material.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/ui/widgets/slides/slide_widget_factory.dart';

class DonutSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    // TODO: implement buildEditWidget
    throw UnimplementedError();
  }

  @override
  Widget buildInfoWidget(BuildContext slidext) {
    // TODO: implement buildInfoWidget
    throw UnimplementedError();
  }

  @override
  Widget buildSummaryWidget(BuildContext slidext) {
    // TODO: implement buildSummaryWidget
    throw UnimplementedError();
  }

  @override
  Widget buildWidget(Slide slide) {
    return Column(
      children: <Widget>[
        Text(slide.name),
        Divider(),
        Text('continue here...'),
      ],
    );
  }
}
