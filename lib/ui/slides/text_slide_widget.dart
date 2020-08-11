import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/text_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/ppp_keyboard_action.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';

class TextSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildWidget(Slide slide) {
    if (slide is TextSlide) return TextSlideWidget(slide);
    return ErrorContainer('Slide is not of type TextSlide');
  }

  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is TextSlide) return TextSlideEditWidget(slide);
    return ErrorContainer('Slide is not of type TextSlide');
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback onTap) {
    return SummaryWidget(
      title: I18n.of(context).defaultTextSlideName.toUpperCase(),
      iconData: PppIcons.add_slide_text,
      onTap: onTap,
    );
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    return ErrorContainer('InfoWidget for TextSlide not yet implemented');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).defaultTextSlideName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return 'edit hint';
  }
}

class TextSlideWidget extends StatelessWidget {
  final TextSlide textSlide;

  TextSlideWidget(this.textSlide);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              textSlide.name?.toUpperCase() ?? 'unexpected',
              style: GoogleFonts.oswald(
                fontSize: 22.0,
                fontWeight: FontWeight.w300,
                color: ColorPalette.primaryTextColor,
              ),
            ),
            VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
            Text(
              textSlide.content ?? I18n.of(context).defaultTextSlideContent,
              style: GoogleFonts.roboto(
                fontSize: 13.0,
                color: ColorPalette.secondaryTextColor,
                height: 2.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TextSlideEditWidget extends StatefulWidget {
  final TextSlide textSlide;

  TextSlideEditWidget(this.textSlide);

  @override
  _TextSlideEditWidgetState createState() => _TextSlideEditWidgetState();
}

class _TextSlideEditWidgetState extends State<TextSlideEditWidget> {
  final nameController = TextEditingController();
  final nameFocusNode = FocusNode();
  final contentController = TextEditingController();
  final contentFocusNode = FocusNode();
  Repository repository;

  @override
  void initState() {
    super.initState();
    nameController.text = widget.textSlide?.name?.toUpperCase() ?? '';
    nameFocusNode.selectAllOnFocus(nameController);
    contentController.text = widget.textSlide?.content ?? '';
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    repository = Provider.of<Repository>(context);
  }

  @override
  Widget build(BuildContext context) {
    return KeyboardActions(
      config: KeyboardActionsConfig(
        keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
        actions: [
          PppKeyboardAction(focusNode: contentFocusNode, context: context),
        ],
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: kHorizontalContentPadding,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextField(
                textCapitalization: TextCapitalization.characters,
                decoration: null,
                controller: nameController,
                focusNode: nameFocusNode,
                autocorrect: false,
                enableSuggestions: false,
                style: GoogleFonts.oswald(
                  fontSize: 22.0,
                  fontWeight: FontWeight.w300,
                  color: ColorPalette.accentColor,
                ),
                onChanged: (newText) => repository.renameSlide(
                  widget.textSlide,
                  newText,
                ),
              ),
              VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
              TextField(
                decoration: InputDecoration.collapsed(
                  hintText: I18n.of(context).defaultTextSlideContent,
                  hintStyle: GoogleFonts.roboto(
                    fontSize: 13.0,
                    color: ColorPalette.accentColor,
                    height: 2.5,
                  ),
                ),
                controller: contentController,
                focusNode: contentFocusNode,
                maxLines: 1000,
                minLines: 5,
                keyboardType: TextInputType.multiline,
                textInputAction: TextInputAction.newline,
                autocorrect: false,
                enableSuggestions: false,
                style: GoogleFonts.roboto(
                  fontSize: 13.0,
                  color: ColorPalette.accentColor,
                  height: 2.5,
                ),
                onChanged: (newText) => repository.updateSlideContentOf(
                  widget.textSlide,
                  newText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    nameFocusNode.dispose();
    contentController.dispose();
    super.dispose();
  }
}
