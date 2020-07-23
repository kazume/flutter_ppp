import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/fullscreen_dialog_frame.dart';
import 'package:provider/provider.dart';

class ManageSlidesScreen extends StatelessWidget {
  final int briefingId;

  ManageSlidesScreen({@required this.briefingId});

  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<Repository>(context);
    return FullscreenDialogFrame(
      content: _buildSlideList(repo),
      title: I18n.of(context).manageSlides,
      subtitle: I18n.of(context).manageSlidesHint,
    );
  }

  Widget _buildSlideList(Repository repo) {
    return StreamBuilder<List<Slide>>(
      stream: repo.watchAllSlidesForBriefing(briefingId),
      builder: (context, snapshot) {
        return ReorderableListView(
          scrollDirection: Axis.vertical,
          onReorder: (int oldIndex, int newIndex) {
            repo.moveSlide(snapshot.data[oldIndex], oldIndex, newIndex);
          },
          children: List.generate(
            snapshot.data?.length ?? 0,
            (index) => Dismissible(
              direction: DismissDirection.endToStart,
              background: Container(
                color: Colors.red[900],
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Icon(
                      Icons.delete,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              onDismissed: (_) {
                repo.deleteSlide(snapshot.data[index]);
              },
              key: Key('$index'),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kHorizontalContentPadding,
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(0.0),
                  key: Key('$index'),
                  leading: Icon(
                    PppIcons.ui_reorder,
                    color: ColorPalette.primaryTextColor,
                  ),
                  title: Text(
                    (snapshot.data[index].name ?? '').toUpperCase(),
                    style: GoogleFonts.oswald(
                      fontSize: 16.0,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
