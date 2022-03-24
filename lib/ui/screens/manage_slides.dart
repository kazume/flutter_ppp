import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/fullscreen_dialog_frame.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/elements/ppp_snack_bar.dart';
import 'package:provider/provider.dart';
import 'package:reorderables/reorderables.dart';

class ManageSlidesScreen extends StatefulWidget {
  final int briefingId;

  ManageSlidesScreen({required this.briefingId});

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
        if (snapshot.data?.isEmpty == true) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 80.0),
              child: Text(
                I18n.of(context).slideWordNoSlides.toUpperCase(),
                style: GoogleFonts.oswald(
                  fontSize: 20.0,
                ),
              ),
            ),
          );
        }
        return ReorderableColumn(
          needsLongPressDraggable: false,
          onReorder: (oldIndex, newIndex) {
            // TODO: not moving to the last position
            repo.moveSlide(snapshot.data![oldIndex], oldIndex, newIndex);
          },
          children: List.generate(
            snapshot.data?.length ?? 0,
            (index) => Dismissible(
              background: PppDismissibleBackground(),
              secondaryBackground: PppDismissibleBackground(
                direction: DismissDirection.startToEnd,
              ),
              onDismissed: (_) async {
                ScaffoldMessenger.of(context).removeCurrentSnackBar();
                ScaffoldMessenger.of(context).showSnackBar(
                  PppSnackBar(
                    text: I18n.of(context).slideDeletedMessage,
                    buttonText: I18n.of(context).buttonTextUndo,
                    onTap: () {
                      repo.undoLastSlideDelete();
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    },
                  ),
                );
                repo.deleteSlide(snapshot.data![index]);
              },
              key: UniqueKey(),
              //Key('$index'),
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
                    leading: Container(
                      height: double.infinity,
                      child: Icon(
                        PppIcons.ui_reorder,
                        color: ColorPalette.primaryTextColor,
                        size: 18.0,
                      ),
                    ),
                    title: Text(
                      snapshot.data![index].name.toUpperCase(),
                      style: GoogleFonts.oswald(
                        fontSize: oswaldStandardFontSize,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
        /*return ReorderableListView(
          scrollDirection: Axis.vertical,
          onReorder: (int oldIndex, int newIndex) {
            repo.moveSlide(snapshot.data![oldIndex], oldIndex, newIndex);
          },
          children: List.generate(
            snapshot.data?.length ?? 0,
            (index) => Dismissible(
              //direction: DismissDirection.endToStart,
              background: PppDismissibleBackground(),
              secondaryBackground: PppDismissibleBackground(
                direction: DismissDirection.startToEnd,
              ),
              onDismissed: (_) async {
                bool shouldDelete = true;
                ScaffoldMessenger.of(context).removeCurrentSnackBar();
                ScaffoldMessenger.of(context).showSnackBar(
                  PppSnackBar(
                    text: I18n.of(context).slideDeletedMessage,
                    buttonText: I18n.of(context).buttonTextUndo,
                    onTap: () {
                      repo.undoLastSlideDelete();
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    },
                  ),
                );
                if (shouldDelete) {
                  repo.deleteSlide(snapshot.data![index]);
                } else {
                  setState(() {});
                }
              },
              key: UniqueKey(),
              //Key('$index'),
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
                    leading: Container(
                      height: double.infinity,
                      child: Icon(
                        PppIcons.ui_reorder,
                        color: ColorPalette.primaryTextColor,
                        size: 18.0,
                      ),
                    ),
                    title: Text(
                      snapshot.data![index].name.toUpperCase(),
                      style: GoogleFonts.oswald(
                        fontSize: oswaldStandardFontSize,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );*/
      },
    );
  }
}
