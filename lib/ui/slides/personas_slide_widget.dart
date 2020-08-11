import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/personas_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';

class PersonasSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildWidget(Slide slide) {
    if (slide is PersonasSlide) {
      return PersonasSlideWidget(slide);
    }
    return ErrorContainer('slide is not of type \"Personas\"');
  }

  @override
  Widget buildEditWidget(Slide slide) {
    return ErrorContainer('edit for Personas not yet implemented');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    throw UnimplementedError();
  }

  @override
  Widget buildSummaryWidget(BuildContext context, onTap) {
    // TODO: implement buildSummaryWidget
    return SummaryWidget(
      title: I18n.of(context).defaultPersonasSlideName.toUpperCase(),
      iconData: Icons.people_outline,
      onTap: onTap,
    );
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).defaultPersonasSlideName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return 'edit hint';
  }
}

class PersonasSlideWidget extends StatefulWidget {
  final PersonasSlide slide;

  PersonasSlideWidget(this.slide);

  @override
  _PersonasSlideWidgetState createState() => _PersonasSlideWidgetState();
}

class _PersonasSlideWidgetState extends State<PersonasSlideWidget> {
  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        accentColor: ColorPalette.primaryTextColor,
        unselectedWidgetColor: ColorPalette.primaryTextColor,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: kHorizontalContentPadding/2,
        ),
        child: ReorderableListView(
          onReorder: (int oldIndex, int newIndex) {
            setState(() {
              widget.slide.movePersona(from: oldIndex, to: newIndex);
            });
          },
          children: widget.slide.personas
              .map((e) => ExpansionTile(
                    key: ValueKey(e.name),
                    title: Text(e.name),
                    leading: Icon(e.avatar),
                    children: <Widget>[Text(e.story)],
                  ))
              .toList(),
        ),
      ),
    );
  }
}
