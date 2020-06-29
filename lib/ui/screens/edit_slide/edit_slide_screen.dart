import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/widgets/bottom_bar_frame.dart';
import 'package:ppp/ui/widgets/ppp_app_bars.dart';
import 'package:ppp/ui/widgets/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';

class EditSlideScreen extends StatelessWidget {
  final Slide slide;

  EditSlideScreen({
    @required this.slide,
  });

  @override
  Widget build(BuildContext context) {
    return BottomBarFrame.colored(
      appBar: PppAppBar(
        leadingIcon: Icon(Icons.arrow_back),
      ),
      content: Column(
        children: <Widget>[
          EditSlideScreenHeader(slide: slide),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: SlideWidgetFactory.getEditWidgetFor(slide: slide),
          ),
        ],
      ),
      fabIcon: Icon(Icons.check),
      fabAction: () async {
        Navigator.of(context).pop();
      },
      bottomAppBar: PppBottomAppBar.colored(
        rightBottomBarIconButton: IconButton(
          icon: Icon(Icons.new_releases),
          onPressed: () {},
        ),
      ),
    );
  }
}

class EditSlideScreenHeader extends StatelessWidget {
  final Slide slide;

  EditSlideScreenHeader({this.slide});

  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<Repository>(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          StreamBuilder<Briefing>(
            stream: repo.watchBriefing(slide.briefingId),
            builder: (context, snapshot) {
              return Text(
                snapshot.data?.name?.toUpperCase() ?? '',
                style: GoogleFonts.oswald(
                  fontWeight: FontWeight.w500,
                  fontSize: 16.0,
                ),
              );
            }
          ),
          Text(
            '',
            style: GoogleFonts.oswald(
              fontWeight: FontWeight.w200,
              fontSize: 20.0,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 12.0, bottom: 24.0),
            child: Divider(
              color: ColorPalette.secondaryTextColor,
            ),
          ),
        ],
      ),
    );
  }
}
