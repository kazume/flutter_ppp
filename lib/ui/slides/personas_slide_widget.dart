import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:keyboard_actions/keyboard_actions.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/personas_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/fading_route.dart';
import 'package:ppp/ui/common/labeled_value_lists.dart';
import 'package:ppp/ui/common/ppp_keyboard_action.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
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
    throw UnimplementedError();
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      title: getDefaultName(context),
      iconData: PppIcons.add_slide_personas,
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
        highlightColor: Colors.transparent,
        // remove ripple
        splashColor: Colors.transparent,
        // remove ripple
        accentColor: ColorPalette.primaryTextColor,
        unselectedWidgetColor: ColorPalette.primaryTextColor,
        dividerColor: Colors.transparent,
      ),
      child: NameAndContentFrame(
        slide: personasSlide,
        child: ColumnBuilder(
          itemCount: personasSlide.personas.length,
          itemBuilder: (context, index) {
            final persona = personasSlide.personas[index];
            print('persona: ${persona.name}');
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ExpansionTile(
                    //key: ValueKey(persona.name),
                    title: Text(persona.name),
                    tilePadding: EdgeInsets.all(0.0),
                    leading: Container(
                      width: 60.0,
                      height: 60.0,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: ColorPalette.primaryScaffoldBackgroundColor),
                      child: Icon(
                        IconData(
                          persona.avatarCodePoint,
                          fontFamily: PppIcons.kPppIconsFontFamily,
                        ),
                        size: 40.0,
                      ),
                    ),
                    children: [Text(persona.story)],
                  ),
                ),
                index < personasSlide.personas.length - 1
                    ? Divider(color: ColorPalette.dividerColor)
                    : Container(),
              ],
            );
          },
        ),
      ),
    );
  }
}

const iconSize = 36.0;
const avatarSize = 56.0;

class PersonasSlideEditWidget extends StatefulWidget {
  final PersonasSlide personasSlide;

  PersonasSlideEditWidget(this.personasSlide);

  @override
  _PersonasSlideEditWidgetState createState() =>
      _PersonasSlideEditWidgetState();
}

class _PersonasSlideEditWidgetState extends State<PersonasSlideEditWidget> {
  Repository _repository;
  final _personas = List<LabeledPersonaList>();

  @override
  Widget build(BuildContext context) {
    return EditableNameAndContentFrame(
      slide: widget.personasSlide,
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
        highlightColor: Colors.transparent,
        // remove ripple
        splashColor: Colors.transparent,
        // remove ripple
        accentColor: ColorPalette.primaryTextColor,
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
              final persona = _personas[index].values[0];
              print('persona: ${persona.name}');
              return Column(
                children: [
                  Divider(
                    color: ColorPalette.dividerColor,
                    height: 0.0,
                  ),
                  Dismissible(
                    onDismissed: (_) {
                      widget.personasSlide.removePersonaAt(index);
                      _repository
                          .updateSlideDataOf(widget.personasSlide)
                          .then((value) => _loadItems(true));
                    },
                    direction: DismissDirection.endToStart,
                    background: PppDismissibleBackground(),
                    key: UniqueKey(),
                    child: EditablePersonaTile(_personas[index]),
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
      padding: const EdgeInsets.only(bottom: 8.0),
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
              widget.personasSlide.addPersona(result.codePoint, 'name',
                  'story ohfohoh hfiohao oahfoahfio oahfiahfo oahoiahfoa ohaohaoih oahcioahc ');
              final lastIndex = widget.personasSlide.personas.length - 1;
              widget.personasSlide.movePersona(from: lastIndex, to: 0);
              _repository
                  .updateSlideDataOf(widget.personasSlide)
                  .then((value) => _loadItems(true));
            }
          },
        ),
      ),
    );
  }

  void _loadItems([bool shouldSetState = false]) {
    _personas.clear();
    widget.personasSlide.personas.asMap().forEach((index, persona) {
      _personas.add(LabeledPersonaList(label: '$index', personas: [persona])
        ..addListener(() async {
          final pers = _personas[index].values[0];
          widget.personasSlide.changePersonaIconAt(index, pers.avatarCodePoint);
          widget.personasSlide.renamePersonaAt(index, pers.name);
          widget.personasSlide.changeStoryAt(index, pers.story);
          bool sss = persona.avatarCodePoint != pers.avatarCodePoint;
          await _repository.updateSlideDataOf(widget.personasSlide);
          if (sss) {
            setState(() {});
          }
        }));
    });
    if (shouldSetState) {
      setState(() {});
    }
  }
}

Future<IconData> _choosePersona(BuildContext context) async {
  final result = await Navigator.of(context).push(
    FadingRoute(
      widget: AddPersonaScreen(),
    ),
  );
  return result;
}

class EditablePersonaTile extends StatefulWidget {
  final LabeledPersonaList persona;

  EditablePersonaTile(this.persona);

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
    _nameController.text = widget.persona.values[0].name;
    _storyController.text = widget.persona.values[0].story;
    _nameFocusNode.selectAllOnFocus(_nameController);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: KeyboardActions(
        config: KeyboardActionsConfig(
          keyboardActionsPlatform: KeyboardActionsPlatform.ALL,
          actions: [
            PppKeyboardAction(focusNode: _storyFocusNode, context: context),
          ],
        ),
        child: ExpansionTile(
          initiallyExpanded: widget.persona.label == '0',
          key: UniqueKey(),
          // TODO: remove + 16.0 when ExpansionTile gets a tilePadding
          childrenPadding: EdgeInsets.only(left: avatarSize + 16.0),
          title: TextField(
            decoration: InputDecoration(
              contentPadding: EdgeInsets.symmetric(vertical: 16.0),
              border: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              isDense: true,
              // TODO: add I18n
              hintText: 'Name',
              hintStyle:
                  GoogleFonts.roboto(color: ColorPalette.editableHintColor),
            ),
            style: GoogleFonts.oswald(
              fontSize: 14.0,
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
            onChanged: (text) {
              print('new text = $text');
              final oldPersona = widget.persona.values[0];
              widget.persona.setValueAt(
                0,
                Persona(
                  oldPersona.avatarCodePoint,
                  text,
                  oldPersona.story,
                ),
              );
            },
          ),
          tilePadding: EdgeInsets.all(0.0),
          leading: AvatarIconButton(
            iconSize: iconSize,
            buttonSize: avatarSize,
            iconData: IconData(
              widget.persona.values[0].avatarCodePoint,
              fontFamily: PppIcons.kPppIconsFontFamily,
            ),
            onPressed: () async {
              final result = await _choosePersona(context);
              if (result is IconData) {
                print('${result.codePoint}');
                final oldPersona = widget.persona.values[0];
                final newPersona = Persona(
                  result.codePoint,
                  oldPersona.name,
                  oldPersona.story,
                );
                print(
                    'newPersona: ${newPersona.avatarCodePoint}, ${newPersona.name}');
                widget.persona.setValueAt(0, newPersona);
              }
            },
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
                // TODO: add I18n
                hintText: 'Story',
                hintStyle:
                    GoogleFonts.roboto(color: ColorPalette.editableHintColor),
              ),
              style: GoogleFonts.oswald(
                fontSize: 14.0,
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
              onChanged: (text) {
                print('new story = $text');
                final oldPersona = widget.persona.values[0];
                widget.persona.setValueAt(
                  0,
                  Persona(
                    oldPersona.avatarCodePoint,
                    oldPersona.name,
                    text,
                  ),
                );
              },
            ),
          ],
          expandedAlignment: Alignment.centerLeft,
        ),
      ),
    );
  }
}
