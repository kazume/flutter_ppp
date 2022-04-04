import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/text_slide.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/styles.dart';

class SliverEditableNameAndContentFrame extends StatefulWidget {
  final Slide slide;
  final List<Widget> slivers;
  final Widget? sliverFillRemaining;
  final bool showContent;
  final ScrollController controller;

  SliverEditableNameAndContentFrame({
    required this.slide,
    List<Widget>? slivers,
    this.sliverFillRemaining,
    this.showContent = true,
    ScrollController? controller,
  })  : this.slivers = slivers ?? [],
        this.controller = controller ?? ScrollController();

  @override
  _SliverEditableNameAndContentFrameState createState() =>
      _SliverEditableNameAndContentFrameState();
}

class _SliverEditableNameAndContentFrameState
    extends State<SliverEditableNameAndContentFrame> {
  final _nameController = TextEditingController();
  final _nameFocusNode = FocusNode();
  final _contentController = TextEditingController();
  final _contentFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.slide.name.toUpperCase();
    _nameFocusNode.selectAllOnFocus(_nameController);
    _contentController.text = widget.slide.content ?? '';
    _contentFocusNode.selectAllOnFocus(_contentController);
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      controller: widget.controller,
      shrinkWrap: true,
      slivers: [
        SliverList(
          delegate: SliverChildListDelegate(
            [
              Column(
                children: [
                  VerticalSpacer(20),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: kHorizontalContentPadding,
                    ),
                    child: TextField(
                      textCapitalization: TextCapitalization.characters,
                      decoration: null,
                      controller: _nameController,
                      focusNode: _nameFocusNode,
                      style: GoogleFonts.oswald(
                        fontSize: 22.0,
                        fontWeight: FontWeight.w300,
                        color: ColorPalette.accentColor,
                      ),
                      onChanged: (newText) {
                        widget.slide.name = newText.toUpperCase();
                      },
                    ),
                  ),
                  VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
                ],
              ),
            ],
          ),
        ),
        ...widget.slivers,
        SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              widget.sliverFillRemaining ?? Container(),
              _buildContent(),
            ],
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocusNode.dispose();
    _contentController.dispose();
    _contentFocusNode.dispose();
    super.dispose();
  }

  Widget _buildContent() {
    return widget.showContent
        ? Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kHorizontalContentPadding,
                ),
                child: TextField(
                  // TODO: use normal input decoration to support multi-line
                  decoration: InputDecoration.collapsed(
                    hintText: widget.slide is TextSlide
                        ? I18n.of(context).defaultTextSlideContentHint
                        : I18n.of(context).defaultSlideContentHint,
                    hintStyle: editableRobotoStyle,
                  ),
                  controller: _contentController,
                  focusNode: _contentFocusNode,
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.newline,

                  enableSuggestions: true,
                  style: editableRobotoStyle,
                  onChanged: (newText) => widget.slide.content = newText,
                ),
              ),
              VerticalSpacer(kToolbarHeight),
            ],
          )
        : VerticalSpacer(kToolbarHeight);
  }
}

class EditableNameAndContentFrame extends StatefulWidget {
  final Slide slide;
  final Widget? child;
  final bool showContent;

  EditableNameAndContentFrame({
    required this.slide,
    this.child,
    this.showContent = true,
  });

  @override
  _EditableNameAndContentFrameState createState() =>
      _EditableNameAndContentFrameState();
}

class _EditableNameAndContentFrameState
    extends State<EditableNameAndContentFrame> {
  final _nameController = TextEditingController();
  final _nameFocusNode = FocusNode();
  final _contentController = TextEditingController();
  final _contentFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.slide.name.toUpperCase();
    _nameFocusNode.selectAllOnFocus(_nameController);
    _contentController.text = widget.slide.content ?? '';
    _contentFocusNode.selectAllOnFocus(_contentController);
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return SingleChildScrollView(
      child: Container(
        constraints: BoxConstraints(minHeight: screenHeight - kToolbarHeight),
        child: Column(
          children: [
            VerticalSpacer(20),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: kHorizontalContentPadding,
              ),
              child: TextField(
                textCapitalization: TextCapitalization.characters,
                decoration: null,
                controller: _nameController,
                focusNode: _nameFocusNode,
                style: GoogleFonts.oswald(
                  fontSize: 22.0,
                  fontWeight: FontWeight.w300,
                  color: ColorPalette.accentColor,
                ),
                onChanged: (newText) {
                  widget.slide.name = newText.toUpperCase();
                },
              ),
            ),
            _buildChildAndContent(),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nameFocusNode.dispose();
    _contentController.dispose();
    _contentFocusNode.dispose();
    super.dispose();
  }

  Widget _buildChildAndContent() {
    final spacerAndChild = Column(
      children: [
        widget.child != null
            ? Column(
                children: [
                  VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
                  widget.child!,
                ],
              )
            : Container(),
      ],
    );
    final spacerAndContent = widget.showContent
        ? Column(
            children: [
              VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kHorizontalContentPadding,
                ),
                child: TextField(
                  // TODO: use normal input decoration to support multi-line
                  decoration: InputDecoration.collapsed(
                    hintText: widget.slide is TextSlide
                        ? I18n.of(context).defaultTextSlideContentHint
                        : I18n.of(context).defaultSlideContentHint,
                    hintStyle: editableRobotoStyle,
                  ),
                  controller: _contentController,
                  focusNode: _contentFocusNode,
                  maxLines: null,
                  keyboardType: TextInputType.multiline,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.newline,

                  enableSuggestions: true,
                  style: editableRobotoStyle,
                  onChanged: (newText) => widget.slide.content = newText,
                ),
              ),
            ],
          )
        : Container();
    return Column(
      children: [
        spacerAndChild,
        spacerAndContent,
      ],
    );
  }
}

class NameAndContentFrame extends StatelessWidget {
  final Slide slide;
  final Widget? child;
  final bool showContent;
  final bool showContentAboveChild;
  final double spaceBetweenNameAndContent;
  final bool isScrollable;

  NameAndContentFrame({
    required this.slide,
    this.child,
    this.showContent = true,
    this.showContentAboveChild = false,
    this.spaceBetweenNameAndContent = kVerticalSpaceBetweenNameAndContent,
    this.isScrollable = true,
  });

  @override
  Widget build(BuildContext context) {
    return isScrollable
        ? SingleChildScrollView(
            child: _buildNonScrollableChild(context),
          )
        : _buildNonScrollableChild(context);
  }

  Widget _buildNonScrollableChild(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Container(
      constraints: BoxConstraints(minHeight: screenHeight - kToolbarHeight),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VerticalSpacer(20),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: kHorizontalContentPadding,
            ),
            child: Container(
              width: double.infinity,
              child: Text(
                slide.name.toUpperCase(),
                style: GoogleFonts.oswald(
                  fontSize: 22.0,
                  fontWeight: FontWeight.w300,
                  color: ColorPalette.primaryTextColor,
                ),
              ),
            ),
          ),
          _buildChildAndContent(context),
          SizedBox(height: kBottomNavigationBarHeight),
        ],
      ),
    );
  }

  Widget _buildChildAndContent(BuildContext context) {
    final spacerAndChild = child != null
        ? Column(
            children: [
              VerticalSpacer(spaceBetweenNameAndContent),
              child!,
            ],
          )
        : Container();
    final contentIsNotNullOrEmpty = slide.content?.isNotEmpty ?? false;
    final spacerAndContent = showContent && contentIsNotNullOrEmpty
        ? Column(
            children: [
              VerticalSpacer(kVerticalSpaceBetweenNameAndContent),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kHorizontalContentPadding,
                ),
                child: Container(
                  width: double.infinity,
                  child: Text(
                    slide.content ?? I18n.of(context).defaultSlideContent,
                    style: nonEditableRobotoStyle,
                  ),
                ),
              ),
            ],
          )
        : Container();
    return showContentAboveChild
        ? Column(
            children: [
              spacerAndContent,
              spacerAndChild,
            ],
          )
        : Column(
            children: [
              spacerAndChild,
              spacerAndContent,
            ],
          );
  }
}
