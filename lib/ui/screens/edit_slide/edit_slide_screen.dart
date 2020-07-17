import 'package:flutter/material.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/widgets/bottom_bar_frame.dart';
import 'package:ppp/ui/widgets/ppp_app_bars.dart';
import 'package:ppp/ui/widgets/slide_screen_header.dart';
import 'package:ppp/ui/widgets/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';

class EditSlideScreen extends StatelessWidget {
  final Slide slide;

  EditSlideScreen({@required this.slide});

  @override
  Widget build(BuildContext context) {
    final repository = Provider.of<Repository>(context);
    return BottomBarFrame.colored(
      appBar: PppAppBar(
        leadingIcon: Icon(PppIcons.ui_undo),
        leadingAction: () => repository.discardEditOfSlide(slide),
      ),
      content: Column(
        children: <Widget>[
          StreamBuilder<Briefing>(
            stream: repository.watchBriefing(slide.briefingId),
            builder: (context, briefingSnapshot) {
              return SlideScreenHeader(
                briefingName: briefingSnapshot.data?.name ?? '',
                editHint: slide.editHint,
              );
            },
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: kHorizontalContentPadding),
              child: SlideWidgetFactory.getEditWidgetFor(slide: slide),
            ),
          ),
        ],
      ),
      fabIcon: Icon(Icons.check),
      fabAction: () async {
        print(slide);
        await repository.commitEditOfSlide(slide);
        Navigator.of(context).pop();
      },
      bottomAppBar: PppBottomAppBar.colored(
        rightBottomBarIconButton: IconButton(
          icon: Icon(Icons.help),
          onPressed: () {},
        ),
      ),
    );
  }
}
