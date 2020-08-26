import 'package:flutter/material.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/minimum_viable_product_slide.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';

class MinimumViableProductSlideWidget extends StatelessWidget {
  final MinimumViableProductSlide slide;

  MinimumViableProductSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          RotatedBox(
              child: Container(child: Text('MVP'), color: Colors.grey),
              quarterTurns: 3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: slide.mustHaves.map((e) => Text(e)).toList(),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: slide.niceToHaves.map((e) => Text(e)).toList(),
            ),
          )
        ],
      ),
    );
  }
}

class MinimumViableProductSlideWidgetBuilder extends SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    return ErrorContainer('edit not yet implemented');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    return ErrorContainer();
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback onCreateSlide) {
    return SummaryWidget(
      title: 'MVP',
      iconData: PppIcons.add_slide_mvp,
      onCreateSlide: onCreateSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is MinimumViableProductSlide) {
      return MinimumViableProductSlideWidget(slide);
    }
    return ErrorContainer('slide is not of type \'MVP\'');
  }

  @override
  String getDefaultName(BuildContext context) {
    return 'M-V-P';
  }

  @override
  String getEditHint(BuildContext context) {
    return '🤔';
  }
}
