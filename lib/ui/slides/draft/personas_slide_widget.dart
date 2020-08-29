import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/personas_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';

class PersonasSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is PersonasSlide) {
      return PersonasSlideEditWidget(slide);
    }
    return ErrorContainer('slide is not of type \"Personas\"');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    throw UnimplementedError();
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      title: I18n.of(context).personasSlideDefaultName.toUpperCase(),
      iconData: Icons.people_outline,
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is PersonasSlide) {
      return PersonasSlideWidget(slide);
    }
    return ErrorContainer('slide is not of type \"Personas\"');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).personasSlideDefaultName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).personasSlideEditHint.toLowerCase();
  }
}

class PersonasSlideWidget extends StatelessWidget {
  final PersonasSlide slide;

  PersonasSlideWidget(this.slide);

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        accentColor: ColorPalette.primaryTextColor,
        unselectedWidgetColor: ColorPalette.primaryTextColor,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: kHorizontalContentPadding / 2,
        ),
        child: ListView(
          children: slide.personas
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

class PersonasSlideEditWidget extends StatefulWidget {
  final PersonasSlide personasSlide;

  PersonasSlideEditWidget(this.personasSlide);

  @override
  _PersonasSlideEditWidgetState createState() =>
      _PersonasSlideEditWidgetState();
}

class _PersonasSlideEditWidgetState extends State<PersonasSlideEditWidget> {
  final nameController = TextEditingController();
  final nameFocusNode = FocusNode();
  final contentController = TextEditingController();
  final contentFocusNode = FocusNode();
  Repository repository;

  @override
  Widget build(BuildContext context) {
    return Container();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    repository = Provider.of<Repository>(context);
  }

  @override
  void initState() {
    super.initState();
    nameController.text = widget.personasSlide?.name?.toUpperCase() ?? '';
    nameFocusNode.selectAllOnFocus(nameController);
    contentController.text = widget.personasSlide?.content ?? '';
  }
}
