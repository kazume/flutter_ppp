import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/personas_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/fading_route.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/common/value_holders.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/ppp_buttons.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/screens/add_persona.dart';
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
    return Scaffold(
      appBar: PppAppBar(),
      body: ErrorContainer('InfoWidget for PersonasSlide not yet implemented'),
    );
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      sortOrder: 10,
      semanticsLabel: getDefaultName(context),
      assetPath: 'assets/svg/personas.svg',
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
  final PersonasSlide personasSlide;

  PersonasSlideWidget(this.personasSlide);

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        // remove ripple
        highlightColor: Colors.transparent,
        // remove ripple
        splashColor: Colors.transparent,
        unselectedWidgetColor: ColorPalette.primaryTextColor,
        dividerColor: Colors.transparent,
      ),
      child: NameAndContentFrame(
        slide: personasSlide,
        showContent: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: kHorizontalContentPadding,
          ),
          child: _buildChild(context),
        ),
      ),
    );
  }

  Widget _buildChild(BuildContext context) {
    return personasSlide.personas.isNotEmpty
        ? ColumnBuilder(
            itemCount: personasSlide.personas.length,
            itemBuilder: (context, index) {
              final persona = personasSlide.personas[index];
              return Column(
                children: [
                  ExpansionTile(
                    textColor: ColorPalette.primaryTextColor,
                    iconColor: ColorPalette.primaryTextColor,
                    key: ValueKey(persona.uniqueId),
                    title: Text(
                      persona.name,
                      style: GoogleFonts.oswald(
                        fontWeight: FontWeight.w500,
                        fontSize:
                            oswaldStandardFontSize, // TODO: oswald standard fontSize
                      ),
                    ),
                    tilePadding: EdgeInsets.all(0.0),
                    leading: Container(
                      width: 60.0,
                      height: 60.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: ColorPalette.primaryScaffoldBackgroundColor,
                      ),
                      child: Icon(
                        PppIconUtilities.getIconDataFor(
                          persona.avatarCodePoint,
                        ),
                        size: 40.0,
                      ),
                    ),
                    children: [
                      Padding(
                        padding: EdgeInsets.only(bottom: 16.0, top: 8.0),
                        child: Text(
                          persona.story,
                          style: GoogleFonts.roboto(
                            fontSize: robotoStandardFontSize,
                          ),
                        ),
                      ),
                    ],
                    expandedAlignment: Alignment.centerLeft,
                    // TODO: remove + 16.0 when ExpansionTile gets a tilePadding
                    childrenPadding: EdgeInsets.only(left: avatarSize + 20.0),
                  ),
                  index < personasSlide.personas.length - 1
                      ? Divider(color: ColorPalette.dividerColor)
                      : Container(),
                ],
              );
            },
          )
        : SizedBox(
            height: MediaQuery.of(context).size.height / 2,
            child: EmptyStateIconButton(),
          );
  }
}

const iconSize = 36.0;
const avatarSize = 56.0;

Future<IconData?> _choosePersona(BuildContext context) async {
  final result = await Navigator.of(context).push(
    FadingRoute(widget: AddPersonaScreen()),
  );
  return result;
}

class PersonasSlideEditWidget extends StatefulWidget {
  final PersonasSlide personasSlide;

  PersonasSlideEditWidget(this.personasSlide);

  @override
  _PersonasSlideEditWidgetState createState() =>
      _PersonasSlideEditWidgetState();
}

class _PersonasSlideEditWidgetState extends State<PersonasSlideEditWidget> {
  late Repository _repository;
  final _personas = <PersonaValueHolder>[];
  final _expandedIds = <int>[];

  @override
  Widget build(BuildContext context) {
    return EditableNameAndContentFrame(
      slide: widget.personasSlide,
      showContent: false,
      child: _buildChild(),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _repository = Provider.of<Repository>(context);
    _loadItems();
  }

  Widget _buildChild() {
    return Theme(
      data: Theme.of(context).copyWith(
        // remove ripple
        highlightColor: Colors.transparent,
        // remove ripple
        splashColor: Colors.transparent,
        //accentColor: ColorPalette.primaryTextColor,
        unselectedWidgetColor: ColorPalette.primaryTextColor,
        dividerColor: Colors.transparent,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAddIcon(),
          VerticalSpacer(8.0),
          ColumnBuilder(
            itemCount: _personas.length,
            itemBuilder: (context, index) {
              final personaVH = _personas[index];
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: kHorizontalContentPadding,
                    ),
                    child: Divider(
                      color: ColorPalette.dividerColor,
                      height: 0.0,
                    ),
                  ),
                  Dismissible(
                    key: UniqueKey(),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: kHorizontalContentPadding,
                      ),
                      child: EditablePersonaTile(_personas[index]),
                    ),
                    onDismissed: (_) {
                      _saveExpanded(
                        expanded: false,
                        personaValueHolder: personaVH,
                      );
                      widget.personasSlide.removePersonaAt(index);
                      // _repository
                      //     .updateSlideDataOf(widget.personasSlide)
                      //     .then((value) => _loadItems(true));
                      _loadItems(shouldSetState: true);
                    },
                    direction: DismissDirection.endToStart,
                    background: PppDismissibleBackground(),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAddIcon() {
    return Padding(
      padding: const EdgeInsets.only(
        left: kHorizontalContentPadding,
        right: kHorizontalContentPadding,
        bottom: 8.0,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: AvatarIconButton(
          backgroundColor: ColorPalette.accentColor,
          iconData: PppIcons.ui_row_add,
          iconSize: iconSize,
          buttonSize: avatarSize,
          iconColor: Colors.white,
          onPressed: () async {
            final result = await _choosePersona(context);
            if (result is IconData) {
              final newPersona = Persona.withNewId(result.codePoint, '', '');
              _saveExpanded(expanded: true, persona: newPersona);
              widget.personasSlide.addPersona(newPersona);
              final lastIndex = widget.personasSlide.personas.length - 1;
              widget.personasSlide.movePersona(from: lastIndex, to: 0);
              _loadItems(shouldSetState: true);
            }
          },
        ),
      ),
    );
  }

  // builds the list of PersonaValueHolders - shouldSetState will trigger a
  // rebuild of the screen which is necessary after a new persona has been added
  void _loadItems({bool shouldSetState = false}) {
    print('loading items with shouldSetState = $shouldSetState');
    _personas.clear();
    widget.personasSlide.personas.asMap().forEach((index, persona) {
      final personaVH = PersonaValueHolder(
        persona: persona,
        isExpanded: _expandedIds.contains(persona.uniqueId),
      );
      personaVH.addListener(() async {
        _saveExpanded(
          expanded: personaVH.isExpanded,
          personaValueHolder: personaVH,
        );
        widget.personasSlide.changePersonaIconAt(
          index,
          personaVH.avatarCodePoint,
        );
        widget.personasSlide.renamePersonaAt(index, personaVH.name);
        widget.personasSlide.changeStoryAt(index, personaVH.story);
        // if the persona avatar has been changed, trigger a rebuild of the widget
        bool isRebuildRequired =
            persona.avatarCodePoint != personaVH.avatarCodePoint;
        if (isRebuildRequired) {
          setState(() => _loadItems());
        }
      });
      _personas.add(personaVH);
    });
    if (shouldSetState) {
      setState(() {});
    }
  }

  void _saveExpanded({
    PersonaValueHolder? personaValueHolder,
    Persona? persona,
    required bool expanded,
  }) {
    assert(
      (persona == null || personaValueHolder == null) &&
          (persona != null || personaValueHolder != null),
      'Provide either a Persona or a PersonaValueHolder (but not both)',
    );
    final id = persona?.uniqueId ?? personaValueHolder!.id;
    if (expanded) {
      if (!_expandedIds.contains(id)) {
        _expandedIds.add(id);
      }
    } else {
      _expandedIds.remove(id);
    }
  }
}

class EditablePersonaTile extends StatefulWidget {
  final PersonaValueHolder personaValueHolder;

  EditablePersonaTile(this.personaValueHolder);

  @override
  _EditablePersonaTileState createState() => _EditablePersonaTileState();
}

class _EditablePersonaTileState extends State<EditablePersonaTile> {
  final _nameController = TextEditingController();
  final _storyController = TextEditingController();
  final _nameFocusNode = FocusNode();
  final _storyFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.personaValueHolder.name;
    _storyController.text = widget.personaValueHolder.story;
    _nameFocusNode.selectAllOnFocus(_nameController);
    _storyFocusNode.selectAllOnFocus(_storyController);
  }

  @override
  Widget build(BuildContext context) {
    final personaVH = widget.personaValueHolder;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: ExpansionTile(
        textColor: ColorPalette.primaryTextColor,
        iconColor: ColorPalette.primaryTextColor,
        initiallyExpanded: personaVH.isExpanded,
        key: ValueKey(personaVH.id),
        leading: AvatarIconButton(
          iconSize: iconSize,
          buttonSize: avatarSize,
          iconData: PppIconUtilities.getIconDataFor(personaVH.avatarCodePoint),
          onPressed: () async {
            final result = await _choosePersona(context);
            if (result is IconData) {
              widget.personaValueHolder.avatarCodePoint = result.codePoint;
            }
          },
        ),
        title: TextField(
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 16.0),
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            errorBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            isDense: true,
            hintText: I18n.of(context).personaNameHint,
            hintStyle: GoogleFonts.oswald(
              fontSize: oswaldStandardFontSize,
              color: ColorPalette.editableHintColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          style: GoogleFonts.oswald(
            fontSize: oswaldStandardFontSize,
            fontWeight: FontWeight.w500,
            color: ColorPalette.accentColor,
          ),
          maxLines: null,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.done,
          enableSuggestions: false,
          autocorrect: false,
          textAlign: TextAlign.start,
          controller: _nameController,
          focusNode: _nameFocusNode,
          onChanged: (newName) => widget.personaValueHolder.name = newName,
        ),
        children: [
          TextField(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(vertical: 16.0),
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              isDense: true,
              hintText: I18n.of(context).personaStoryHint,
              hintStyle: GoogleFonts.roboto(
                color: ColorPalette.editableHintColor,
              ),
            ),
            style: GoogleFonts.roboto(
              fontSize: robotoStandardFontSize,
              color: ColorPalette.accentColor,
            ),
            maxLines: null,
            textCapitalization: TextCapitalization.sentences,
            textInputAction: TextInputAction.done,
            enableSuggestions: false,
            autocorrect: false,
            textAlign: TextAlign.start,
            controller: _storyController,
            focusNode: _storyFocusNode,
            onChanged: (newStory) => widget.personaValueHolder.story = newStory,
          ),
        ],
        // TODO: remove + 16.0 when ExpansionTile gets a tilePadding
        childrenPadding: EdgeInsets.only(left: avatarSize + 16.0),
        tilePadding: EdgeInsets.all(0.0),
        expandedAlignment: Alignment.centerLeft,
        onExpansionChanged: (expanded) => personaVH.isExpanded = expanded,
      ),
    );
  }
}
