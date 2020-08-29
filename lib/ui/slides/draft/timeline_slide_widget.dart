import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/timeline_slide.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';

class TimelineSlideWidgetBuilder extends SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    return ErrorContainer('edit widget for Timeline isn\'t implemented yet');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    return ErrorContainer();
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) =>
      SummaryWidget(
        title: I18n.of(context).timelineSlideDefaultName.toUpperCase(),
        iconData: PppIcons.add_slide_timeline,
        onTap: createSlide,
      );

  @override
  Widget buildWidget(Slide slide) {
    if (slide is TimelineSlide) {
      return TimelineSlideWidget(slide);
    }
    return ErrorContainer('Slide is not of type "Timeline"');
  }

  @override
  String getDefaultName(BuildContext context) {
    return 'Time Line';
  }

  @override
  String getEditHint(BuildContext context) {
    return '🤔';
  }
}

class TimelineSlideWidget extends StatelessWidget {
  final TimelineSlide slide;

  TimelineSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Column(
          children: [
            Text('I am a Time Line :>'),
            Divider(),
            ...slide.tableRows.map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        e.header,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Flexible(
                        child: Text(
                          e.content,
                        ),
                      )
                    ],
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
