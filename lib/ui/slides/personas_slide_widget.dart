import 'package:flutter/foundation.dart';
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
import 'package:ppp/ui/common/labeled_value_lists.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/elements/bottom_bar_frame.dart';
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
        child: personasSlide.personas.isNotEmpty
            ? ColumnBuilder(
                itemCount: personasSlide.personas.length,
                itemBuilder: (context, index) {
                  final persona = personasSlide.personas[index];
                  return Column(
                    children: [
                      ExpansionTile(
                        key: ValueKey(persona.getId()),
                        title: Text(
                          persona.name,
                          style: GoogleFonts.oswald(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        tilePadding: EdgeInsets.all(0.0),
                        leading: Container(
                          width: 60.0,
                          height: 60.0,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  ColorPalette.primaryScaffoldBackgroundColor),
                          child: Icon(
                            IconData(
                              persona.avatarCodePoint,
                              fontFamily: PppIcons.kPppIconsFontFamily,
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
                                fontSize: 14.0,
                              ),
                            ),
                          ),
                        ],
                        expandedAlignment: Alignment.centerLeft,
                        // TODO: remove + 16.0 when ExpansionTile gets a tilePadding
                        childrenPadding:
                            EdgeInsets.only(left: avatarSize + 20.0),
                      ),
                      index < personasSlide.personas.length - 1
                          ? Divider(color: ColorPalette.dividerColor)
                          : Container(),
                    ],
                  );
                },
              )
            : Align(
                alignment: Alignment.center,
                child: GestureDetector(
                  // TODO: cleaner alternative to providing BottomBarFrame?
                  onTap: Provider.of<BottomBarFrame>(context).fabAction,
                  child: Icon(
                    Icons.help,
                    size: MediaQuery.of(context).size.width / 5,
                    color: ColorPalette.accentColor,
                  ),
                ),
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
  final expandedIds = List<int>();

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
              return Column(
                children: [
                  Divider(
                    color: ColorPalette.dividerColor,
                    height: 0.0,
                  ),
                  Dismissible(
                    onDismissed: (_) {
                      expandedIds.remove(persona.avatarCodePoint);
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
              final newPersona = Persona(result.codePoint, '', '');
              _setExpanded(newPersona, true);
              widget.personasSlide.addPersona(newPersona);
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
      final lpl = LabeledPersonaList(
        label: '${expandedIds.contains(persona.avatarCodePoint)}',
        personas: [persona],
      );
      lpl.addListener(() async {
        _setExpanded(persona, lpl.label == 'true');
        final pers = _personas[index].values[0];
        widget.personasSlide.changePersonaIconAt(index, pers.avatarCodePoint);
        widget.personasSlide.renamePersonaAt(index, pers.name);
        widget.personasSlide.changeStoryAt(index, pers.story);
        bool sss = persona.avatarCodePoint != pers.avatarCodePoint;
        await _repository.updateSlideDataOf(widget.personasSlide);
        if (sss) {
          setState(() {});
        }
      });
      _personas.add(lpl);
    });
    if (shouldSetState) {
      setState(() {});
    }
  }

  void _setExpanded(Persona persona, bool expanded) {
    if (expanded) {
      if (!expandedIds.contains(persona.getId())) {
        expandedIds.add(persona.getId());
      }
    } else {
      expandedIds.remove(persona.getId());
    }
  }
}

Future<IconData> _choosePersona(BuildContext context) async {
  final result = await Navigator.of(context).push(
    FadingRoute(widget: AddPersonaScreen()),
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
    _storyFocusNode.selectAllOnFocus(_storyController);
  }

  @override
  Widget build(BuildContext context) {
    final persona = widget.persona;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0),
      child: ExpansionTile(
        initiallyExpanded: persona.label == 'true',
        // maintainState: true,
        key: ValueKey(persona.label),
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
              widget.persona.setValueAt(0, newPersona);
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
            // TODO: add I18n
            hintText: 'Name',
            hintStyle: GoogleFonts.oswald(
              fontSize: 14.0,
              color: ColorPalette.editableHintColor,
              fontWeight: FontWeight.w500,
            ),
          ),
          style: GoogleFonts.oswald(
            fontSize: 14.0,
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
          onChanged: (text) {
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
            style: GoogleFonts.roboto(
              fontSize: 14.0,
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
            onChanged: (text) {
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
        // TODO: remove + 16.0 when ExpansionTile gets a tilePadding
        childrenPadding: EdgeInsets.only(left: avatarSize + 16.0),
        tilePadding: EdgeInsets.all(0.0),
        expandedAlignment: Alignment.centerLeft,
        onExpansionChanged: (expanded) => persona.label = '$expanded',
      ),
    );
  }
}

// TODO: remove if unique ID exists
extension on Persona {
  int getId() {
    return this.avatarCodePoint;
  }
}
