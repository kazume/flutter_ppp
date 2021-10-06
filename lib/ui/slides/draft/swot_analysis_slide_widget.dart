import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/swot_analysis_slide.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';

class SwotAnalysisSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    return ErrorContainer('Edit not yet built.');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    return ErrorContainer();
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      title: 'SWOT',
      iconData: PppIcons.add_slide_swot,
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is SwotAnalysisSlide) {
      return SwotAnalysisSlideWidget(slide);
    }
    return ErrorContainer('Slide is not of type \'SWOT\'.');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context)!.swotSlideDefaultName;
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context)!.swotSlideEditHint.toLowerCase();
  }
}

class SwotAnalysisSlideWidget extends StatelessWidget {
  final SwotAnalysisSlide slide;

  SwotAnalysisSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text('S > W > O > T', textScaleFactor: 3.0),
          Divider(thickness: 12.0),
          Text('Strengths:', style: TextStyle(fontWeight: FontWeight.bold)),
          Text(slide.strengths ?? 'n/a'),
          SizedBox(height: 16.0),
          Text('Weaknesses:', style: TextStyle(fontWeight: FontWeight.bold)),
          Text(slide.weaknesses ?? 'n/a'),
          SizedBox(height: 16.0),
          Text('Opportunities:', style: TextStyle(fontWeight: FontWeight.bold)),
          Text(slide.opportunities ?? 'n/a'),
          SizedBox(height: 16.0),
          Text('Threats:', style: TextStyle(fontWeight: FontWeight.bold)),
          Text(slide.threats ?? 'n/a'),
        ],
      ),
    );
  }
}
