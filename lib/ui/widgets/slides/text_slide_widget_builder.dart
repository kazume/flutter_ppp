import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/widgets/slides/slide_widget_factory.dart';
import 'package:ppp/ui/widgets/spacers.dart';
import 'package:provider/provider.dart';

class TextSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildWidget(Slide slide) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              slide.name.toUpperCase(),
              style: GoogleFonts.oswald(
                fontSize: 22.0,
                fontWeight: FontWeight.w300,
                color: ColorPalette.primaryTextColor,
              ),
            ),
            VerticalSpacer(28.0),
            Text(
              slide.content,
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

  @override
  Widget buildEditWidget(Slide slide) {
    return TextSlideEditWidget(slide: slide);
  }
}

class TextSlideEditWidget extends StatefulWidget {
  final Slide slide;

  TextSlideEditWidget({@required this.slide});

  @override
  _TextSlideEditWidgetState createState() => _TextSlideEditWidgetState();
}

class _TextSlideEditWidgetState extends State<TextSlideEditWidget> {
  final nameController = TextEditingController();
  final nameFocusNode = FocusNode();
  final contentController = TextEditingController();
  Repository repository;

  @override
  void initState() {
    super.initState();
    nameController.text = widget.slide?.name?.toUpperCase() ?? '';
    nameFocusNode.selectAllOnFocus(nameController);
    contentController.text = widget.slide?.content ?? '';
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    repository = Provider.of<Repository>(context);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        TextField(
          textCapitalization: TextCapitalization.characters,
          decoration: null,
          controller: nameController,
          focusNode: nameFocusNode,
          style: GoogleFonts.oswald(
            fontSize: 22.0,
            fontWeight: FontWeight.w300,
            color: ColorPalette.accentColor,
          ),
          onChanged: (newText) => repository.renameSlide(
            widget.slide.id,
            newText,
          ),
        ),
        VerticalSpacer(28.0),
        TextField(
          decoration: null,
          controller: contentController,
          maxLines: null,
          style: GoogleFonts.roboto(
            fontSize: 13.0,
            color: ColorPalette.accentColor,
            height: 2.5,
          ),
          onChanged: (newText) => repository.updateSlideContent(
            widget.slide.id,
            newText,
          ),
        ),
      ],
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
