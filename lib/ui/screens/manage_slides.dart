import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/fullscreen_dialog_frame.dart';
import 'package:ppp/ui/elements/ppp_dialogs.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:provider/provider.dart';

class ManageSlidesScreen extends StatefulWidget {
  final int briefingId;

  ManageSlidesScreen({@required this.briefingId});

  @override
  _ManageSlidesScreenState createState() => _ManageSlidesScreenState();
}

class _ManageSlidesScreenState extends State<ManageSlidesScreen> {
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
      stream: repo.watchAllSlidesForBriefing(widget.briefingId),
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data.isEmpty) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.of(context).pop();
          });
        }
        return ReorderableListView(
          scrollDirection: Axis.vertical,
          onReorder: (int oldIndex, int newIndex) {
            repo.moveSlide(snapshot.data[oldIndex], oldIndex, newIndex);
          },
          children: List.generate(
            snapshot.data?.length ?? 0,
            (index) => Dismissible(
              direction: DismissDirection.endToStart,
              background: PppDismissibleBackground(),
              onDismissed: (_) async {
                // TODO: I18n
                final shouldDelete = await PppConfirmationDialog(
                  title: 'Really delete slide?',
                  contentText: 'All slide data will be lost.',
                  negativeButtonText: 'CANCEL',
                  positiveButtonText: 'DELETE',
                ).show(context);
                if (shouldDelete) {
                  repo.deleteSlide(snapshot.data[index]);
                } else {setState(() {

                });}
              },
              key: Key('$index'),
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop(index);
                },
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
          ),
        );
      },
    );
  }
}
