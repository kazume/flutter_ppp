import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/timeline_slide.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/ppp_buttons.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/elements/table_timeline.dart';
import 'package:ppp/ui/elements/table_timeline_input.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';

class TimelineSlideWidgetBuilder extends SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is TimelineSlide) {
      return TimelineSlideEditWidget(slide);
    }
    return ErrorContainer('Slide is not of type TimelineSlide');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    return Scaffold(
      appBar: PppAppBar(),
      body: ErrorContainer('InfoWidget for TimelineSlide not yet implemented'),
    );
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      title: getDefaultName(context),
      iconData: PppIcons.add_slide_timeline,
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is TimelineSlide) {
      return TimelineSlideWidget(slide);
    }
    return ErrorContainer('Slide is not of type Timeline');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).timelineSlideDefaultName;
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).timelideSlideEditHint;
  }
}

class TimelineSlideWidget extends StatelessWidget {
  final TimelineSlide slide;

  TimelineSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(
      slide: slide,
      showContent: slide.tableRows.isNotEmpty,
      child: slide.tableRows.isNotEmpty
          ? Timeline(slide: slide)
          : SizedBox(
              height: MediaQuery.of(context).size.height / 2,
              child: EmptyStateIconButton(),
            ),
    );
  }
}

class TimelineSlideEditWidget extends StatefulWidget {
  final TimelineSlide timelineSlide;

  TimelineSlideEditWidget(this.timelineSlide);

  @override
  _TimelineSlideEditWidgetState createState() =>
      _TimelineSlideEditWidgetState();
}

class _TimelineSlideEditWidgetState extends State<TimelineSlideEditWidget> {
  @override
  Widget build(BuildContext context) {
    return EditableNameAndContentFrame(
      slide: widget.timelineSlide,
      //showContent: false,
      child: TimelineInput(slide: widget.timelineSlide),
    );
  }
}
