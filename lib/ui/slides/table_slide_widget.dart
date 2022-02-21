import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/table_slide.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/ppp_buttons.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/elements/table_timeline.dart';
import 'package:ppp/ui/elements/table_timeline_input.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';

class TableSlideWidgetBuilder extends SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is TableSlide) {
      return TableSlideEditWidget(slide);
    }
    return ErrorContainer('Slide is not of type TableSlide');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    return Scaffold(
      appBar: PppAppBar(),
      body: ErrorContainer('InfoWidget for TableSlide not yet implemented'),
    );
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      title: getDefaultName(context),
      iconData: PppIcons.add_slide_table,
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is TableSlide) {
      return TableSlideWidget(slide);
    }
    return ErrorContainer('Slide is not of type TableSlide');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).tableSlideDefaultName;
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).tableSlideEditHint;
  }
}

class TableSlideWidget extends StatelessWidget {
  final TableSlide slide;

  TableSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return NameAndContentFrame(
      slide: slide,
      showContent: false,
      child: slide.tableRows.isNotEmpty
          ? PppTable(slide: slide)
          : SizedBox(
              height: MediaQuery.of(context).size.height / 2,
              child: EmptyStateIconButton(),
            ),
    );
  }
}

class TableSlideEditWidget extends StatefulWidget {
  final TableSlide slide;

  TableSlideEditWidget(this.slide);

  @override
  _TableSlideEditWidgetState createState() => _TableSlideEditWidgetState();
}

class _TableSlideEditWidgetState extends State<TableSlideEditWidget> {
  @override
  Widget build(BuildContext context) {
    return EditableNameAndContentFrame(
      slide: widget.slide,
      showContent: false,
      child: PppTableInput(slide: widget.slide),
    );
  }
}
