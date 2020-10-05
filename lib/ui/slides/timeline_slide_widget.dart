import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/timeline_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/elements/dot.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/ppp_buttons.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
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
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) =>
      SummaryWidget(
        title: getDefaultName(context),
        iconData: PppIcons.add_slide_timeline,
        onTap: createSlide,
      );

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
  final columnOneFlex = 2;
  final columnTwoFlex = 5;

  TimelineSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(
      slide: slide,
      child: slide.tableRows.isNotEmpty ? Stack(
        children: [
          _buildSeparator(),
          ColumnBuilder(
            itemCount: slide.tableRows.length,
            itemBuilder: (context, index) {
              return Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    flex: columnOneFlex,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 20.0,
                        bottom: 20.0,
                        right: 14.0,
                      ),
                      child: Text(
                        slide.tableRows[index].header,
                        style: GoogleFonts.oswald(
                          fontSize: 13.0,
                          color: index % 2 == 0
                              ? ColorPalette.primaryTextColor
                              : ColorPalette.alternateRowTextColor,
                        ),
                      ),
                    ),
                  ),
                  Dot(
                    size: 8.0,
                    color: index % 2 == 0
                        ? ColorPalette.primaryTextColor
                        : ColorPalette.alternateRowTextColor,
                  ),
                  Expanded(
                    flex: columnTwoFlex,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 20.0,
                        bottom: 20.0,
                        left: 14.0,
                      ),
                      child: Text(
                        slide.tableRows[index].content,
                        style: GoogleFonts.roboto(
                          fontSize: 13.0,
                          color: index % 2 == 0
                              ? ColorPalette.primaryTextColor
                              : ColorPalette.alternateRowTextColor,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ) : EmptyStateIconButton(),
    );
  }

  Widget _buildSeparator() {
    return Positioned.fill(
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            flex: columnOneFlex,
            child: Container(),
          ),
          HorizontalSpacer(1.8),
          Expanded(
            flex: columnTwoFlex,
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(
                    color: ColorPalette.dividerColor,
                    width: 0.8,
                  ),
                ),
              ),
            ),
          ),
        ],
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
      child: TableInput(
        slide: widget.timelineSlide,
        style: TableInputStyle.timeline,
      ),
    );
  }
}
