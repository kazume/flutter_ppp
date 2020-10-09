import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/ppp_keyboard_action.dart';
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

class _EditableNameAndContentFrameState
    extends State<EditableNameAndContentFrame> {
  Repository _repository;
  final _nameController = TextEditingController();
  final _nameFocusNode = FocusNode();
  final _contentController = TextEditingController();
  final _contentFocusNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    final child = SingleChildScrollView(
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
              controller: _nameController,
              focusNode: _nameFocusNode,
              autocorrect: false,
              enableSuggestions: false,
              style: GoogleFonts.oswald(
                fontSize: 22.0,
                fontWeight: FontWeight.w300,
                color: ColorPalette.accentColor,
              ),
              onChanged: (newText) => _repository.renameSlide(
                widget.slide,
                newText,
              ),
            ),
            VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
            widget.child != null
                ? Column(
                    children: [
                      widget.child,
                      VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
                    ],
                  )
                : Container(),
            TextField(
              decoration: InputDecoration.collapsed(
                hintText: I18n.of(context).defaultSlideContent,
                hintStyle: GoogleFonts.roboto(
                  fontSize: 13.0,
                  color: ColorPalette.accentColor,
                  height: 2.5,
                ),
              ),
              controller: _contentController,
              focusNode: _contentFocusNode,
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
              onChanged: (newText) => _repository.updateSlideContentOf(
                widget.slide,
                newText,
              ),
            ),
          ],
        ),
      ),
    );
    return Platform.isIOS
        ? KeyboardActions(
            config: KeyboardActionsConfig(
              keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
              actions: [
                PppKeyboardAction(
                    focusNode: _contentFocusNode, context: context),
              ],
            ),
            child: child,
          )
        : child;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _repository = Provider.of<Repository>(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocusNode.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.slide?.name?.toUpperCase() ?? '';
    _nameFocusNode.selectAllOnFocus(_nameController);
    _contentController.text = widget.slide?.content ?? '';
  }
}

class NameAndContentFrame extends StatelessWidget {
  final Slide slide;
  final Widget child;

  NameAndContentFrame({@required this.slide, this.child});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding:
            const EdgeInsets.symmetric(horizontal: kHorizontalContentPadding),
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
              slide.content ?? I18n.of(context).defaultSlideContent,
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
