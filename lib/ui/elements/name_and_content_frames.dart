import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/ppp_keyboard_action.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:provider/provider.dart';

class EditableNameAndContentFrame extends StatefulWidget {
  final Slide slide;
  final Widget child;

  EditableNameAndContentFrame({
    @required this.slide,
    this.child,
  });

  @override
  _EditableNameAndContentFrameState createState() =>
      _EditableNameAndContentFrameState();
}

class NameAndContentFrame extends StatelessWidget {
  final Slide slide;
  final Widget child;

  NameAndContentFrame({@required this.slide, this.child});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              slide.name?.toUpperCase() ?? 'unexpected',
              style: GoogleFonts.oswald(
                fontSize: 22.0,
                fontWeight: FontWeight.w300,
                color: ColorPalette.primaryTextColor,
              ),
            ),
            VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
            child != null
                ? Column(
                    children: [
                      child,
                      VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
                    ],
                  )
                : Container(),
            Text(
              slide.content ?? I18n.of(context).defaultTextSlideContent,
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

class _EditableNameAndContentFrameState
    extends State<EditableNameAndContentFrame> {
  Repository repository;
  final nameController = TextEditingController();
  final nameFocusNode = FocusNode();
  final contentController = TextEditingController();
  final contentFocusNode = FocusNode();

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
            children: [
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
                  widget.slide,
                  newText,
                ),
              ),
              widget.child ?? Container(),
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
                  widget.slide,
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
  void didChangeDependencies() {
    super.didChangeDependencies();
    repository = Provider.of<Repository>(context);
  }

  @override
  void dispose() {
    nameController.dispose();
    nameFocusNode.dispose();
    contentController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    nameController.text = widget.slide?.name?.toUpperCase() ?? '';
    nameFocusNode.selectAllOnFocus(nameController);
    contentController.text = widget.slide?.content ?? '';
  }
}
