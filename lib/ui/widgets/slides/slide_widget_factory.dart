import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/widgets/slides/chart_slide_widget_builder.dart';
import 'package:ppp/ui/widgets/slides/donut_slide_widget_builder.dart';
import 'package:ppp/ui/widgets/slides/images_slide_widget.dart';
import 'package:ppp/ui/widgets/slides/text_slide_widget_builder.dart';
import 'package:ppp/ui/widgets/spacers.dart';

class SlideWidgetFactory {
  static Widget getSummaryWidgetFor({
    @required BuildContext context,
    @required SlideType type,
  }) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(type);
    return slideWidgetBuilder.buildSummaryWidget(context);
  }

  static Widget getInfoWidgetFor({
    @required BuildContext context,
    @required SlideType type,
  }) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(type);
    return slideWidgetBuilder.buildInfoWidget(context);
  }

  static Widget getWidgetFor({@required Slide slide}) {
    final slideWidgetBuilder = _getSlideWidgetBuilder(slide?.type);
    return slideWidgetBuilder.buildWidget(slide);
  }

  static Widget getEditWidgetFor({@required Slide slide}) {
    final buildStrategy = _getSlideWidgetBuilder(slide?.type);
    return buildStrategy.buildEditWidget(slide);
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
      default:
        return DefaultSlideWidgetBuilder(type: type);
    }
  }
}

/// build strategy interface
abstract class SlideWidgetBuilder {
  Widget buildWidget(Slide slide);

  Widget buildEditWidget(Slide slide);

  Widget buildInfoWidget(BuildContext context);

  Widget buildSummaryWidget(BuildContext context);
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
  }

  @override
  Widget buildSummaryWidget(BuildContext context) {
    return Placeholder();
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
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

class SummaryWidget extends StatelessWidget {
  final String title;
  final IconData iconData;

  SummaryWidget({
    @required this.title,
    @required this.iconData,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: ColorPalette.evenBackgroundColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 26.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              title?.toUpperCase() ?? 'MISSING',
              style: GoogleFonts.oswald(
                fontSize: 16.0,
                fontWeight: FontWeight.w500,
              ),
            ),
            VerticalSpacer(30.0),
            Icon(
              iconData,
              color: ColorPalette.accentColor,
              size: 54.0,
            )
          ],
        ),
      ),
    );
  }
}
