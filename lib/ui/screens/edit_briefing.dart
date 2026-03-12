import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/management/data_file.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/pdf/pdf_generator.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/fading_route.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/fullscreen_dialog_frame.dart';
import 'package:ppp/ui/elements/ppp_dialogs.dart';
import 'package:ppp/ui/screens/pdf/export_slides_stack.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class EditBriefingScreen extends StatefulWidget {
  final int briefingId;

  EditBriefingScreen({required this.briefingId});

  @override
  _EditBriefingScreenState createState() => _EditBriefingScreenState();
}

class _EditBriefingScreenState extends State<EditBriefingScreen> {
  bool _exportAvailable = false;
  List<GlobalKey?> _pdfExportKeys = [];

  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<Repository>(context);
    final dateFormat = DateFormat.yMMMd().add_Hm();

    return FullscreenDialogFrame(
      title: I18n.of(context).briefingOptionsTitle.toUpperCase(),
      content: Stack(
        children: [
          ExportSlidesStack(
            repository: repo,
            briefingId: widget.briefingId,
            keysList: _pdfExportKeys,
            onDrawFinished: () {
              // check_this: the rebuild should be restricted to the one widget
              // otherwise it causes endless rebuild loops if one isn't careful.
              if (!_exportAvailable) {
                setState(() => _exportAvailable = true);
              }
            },
          ),
          Container(
            color: Theme.of(context).dialogBackgroundColor, //.withAlpha(240),
          ),
          SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: kHorizontalContentPadding,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StreamBuilder<String?>(
                    stream: repo
                        .watchBriefing(widget.briefingId)
                        .map((briefing) => briefing!.name),
                    builder: (context, snapshot) {
                      return GestureDetector(
                        onTap: () => _renameBriefing(repo),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Text(
                            snapshot.data ?? '',
                            style: GoogleFonts.oswald(
                              fontWeight: FontWeight.w300,
                              fontSize: 30.0,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  VerticalSpacer(24.0),
                  DefaultTextStyle(
                    style: GoogleFonts.roboto(
                      fontSize: 12.0,
                      color: Colors.black,
                    ),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${I18n.of(context).briefingStarted}:'),
                            VerticalSpacer(4.0),
                            Text('${I18n.of(context).briefingLastEdit}:'),
                          ],
                        ),
                        SizedBox(width: 6.0),
                        StreamBuilder<Briefing?>(
                          stream: repo.watchBriefing(widget.briefingId),
                          builder: (context, briefingSnapshot) {
                            final briefing = briefingSnapshot.data;
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(briefing != null
                                    ? dateFormat.format(briefing.createdAt!)
                                    : '-'),
                                VerticalSpacer(4.0),
                                Text(briefing != null
                                    ? dateFormat.format(briefing.lastEdit!)
                                    : '-'),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  VerticalSpacer(30.0),
                  ListTile(
                    contentPadding: EdgeInsets.all(0.0),
                    leading: Icon(
                      PppIcons.ui_edit,
                      color: Colors.black,
                    ),
                    title: Text(I18n.of(context).briefingRename),
                    onTap: () => _renameBriefing(repo),
                  ),
                  Builder(
                    builder: (ctx) => ListTile(
                      contentPadding: EdgeInsets.all(0.0),
                      leading: Icon(
                        PppIcons.ui_share,
                        color: Colors.black,
                      ),
                      title: Text(
                        I18n.of(context).settingsShareBriefingTitle,
                      ),
                      onTap: () async {
                        // print('generating file...');
                        final file = await DataFile.generate(
                            repository: repo, briefingId: widget.briefingId);
                        // final briefing = await repo.getBriefing(widget.briefingId);
                        // print('file complete - let\'s send it');
                        if (file == null) {
                          //print(
                          //  'ERROR: could not generate briefing backup file.',
                          //);
                        }

                        try {
                          final filePath = file!.path;
                          //print('filePath = $filePath');
                          final box = ctx.findRenderObject() as RenderBox?;
                          await Share.shareXFiles(
                            [XFile(filePath)],
                            sharePositionOrigin: box != null
                                ? box.localToGlobal(Offset.zero) & box.size
                                : Rect.zero,
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '${I18n.of(context).settingsShareBriefingErrorMessage} $e',
                              ),
                              backgroundColor: ColorPalette.accentColor,
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      },
                    ),
                  ),
                  Builder(
                    builder: (BuildContext ctx) {
                      // TODO: builder required?
                      return ListTile(
                        contentPadding: EdgeInsets.all(0.0),
                        leading: Icon(
                          Icons.picture_as_pdf,
                          color: _exportAvailable ? Colors.black : Colors.grey,
                        ),
                        title: Text(
                          I18n.of(context).settingsGeneratePdfTitle,
                          style: TextStyle(
                            color:
                                _exportAvailable ? Colors.black : Colors.grey,
                          ),
                        ),
                        onTap: () async {
                          PppConfirmationDialog(
                            title: I18n.of(context).briefingGeneratePdfTitle,
                            content: Text(
                              I18n.of(context).briefingGeneratePdfContent,
                            ),
                            barrierDismissible: false,
                          )..show(context);
                          double? pixelRatio;
                          // TODO: code still required?
                          // if (false) {
                          //   final pixelRationDialog = PppEntryDialog(
                          //     title:
                          //         'Enter pixel ratio value between 1.0 and 5.0',
                          //     positiveButtonText: 'OK',
                          //     negativeButtonText: 'CANCEL',
                          //     currentValue: '2.0',
                          //     hint: 'value btn 1.0 and 5.0',
                          //   );
                          //   final pixelRatioString =
                          //       await pixelRationDialog.show(context);
                          //   print('pixelRatioString = $pixelRatioString');
                          //   if (pixelRatioString == null) return;
                          //   pixelRatio = double.tryParse(pixelRatioString);
                          //   if (pixelRatio == null ||
                          //       pixelRatio < 1.0 ||
                          //       pixelRatio > 5.0) {
                          //     ScaffoldMessenger.of(ctx).removeCurrentSnackBar();
                          //     ScaffoldMessenger.of(ctx).showSnackBar(
                          //       PppSnackBar(
                          //         text: 'Invalid pixel ratio - using 2.0',
                          //         buttonText: '',
                          //       ),
                          //     );
                          //     pixelRatio = 2.0;
                          //     // let the user read the Snackbar :P
                          //     await Future.delayed(
                          //         Duration(milliseconds: 1000));
                          //   }
                          // }
                          pixelRatio ??= 2.0;
                          PdfGenerator pdf = PdfGenerator();
                          await pdf.printBriefing(
                            repository: repo,
                            id: widget.briefingId,
                            pixelRatio: pixelRatio,
                            renderKeys: _pdfExportKeys,
                            notesCommentsText: I18n.of(context).pdfNotesHeader,
                          );

                          final briefingName =
                              (await repo.getBriefing(widget.briefingId))!.name;
                          final dir = await getApplicationDocumentsDirectory();
                          final docFileName = '${dir.path}/$briefingName.pdf';
                          await pdf.save(docFileName);
                          debugPrint('doc written\n$docFileName');
                          //await Future.delayed(Duration(seconds: 3));
                          await OpenFilex.open(docFileName);
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.all(0.0),
                    leading: Icon(
                      PppIcons.ui_help,
                      color: Colors.black,
                    ),
                    title: Text(I18n.of(context).briefingHelpTitle),
                    onTap: () {
                      Navigator.of(context).push(
                        FadingRoute(
                          widget: FullscreenDialogFrame(
                            title: 'QUICK HELP', // TODO: I18n
                            content: Padding(
                              padding: const EdgeInsets.only(
                                left: kHorizontalContentPadding,
                                right: kHorizontalContentPadding,
                                bottom: 80.0,
                              ),
                              child: Center(
                                child: Image.asset(
                                  'assets/images/onboarding.png',
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.all(0.0),
                    leading: Icon(
                      PppIcons.ui_delete,
                      color: ColorPalette.accentColor,
                    ),
                    title: Text(I18n.of(context).briefingDeleteTitle),
                    onTap: () async {
                      final shouldBeDeleted = await PppConfirmationDialog(
                        title: I18n.of(context).briefingDeleteDialogTitle,
                        positiveButtonText: I18n.of(context)
                            .briefingDeleteDialogPositiveButtonText
                            .toUpperCase(),
                        negativeButtonText: I18n.of(context)
                            .briefingDialogNegativeButtonText
                            .toUpperCase(),
                        content: Text(
                            I18n.of(context).briefingDeleteDialogContentText),
                      ).show(context);
                      if (shouldBeDeleted == true) {
                        final isDeleted =
                            await repo.deleteBriefing(widget.briefingId);
                        if (isDeleted) {
                          Navigator.of(context)
                              .popUntil((route) => route.isFirst);
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _renameBriefing(Repository repository) async {
    final currentName = await repository
        .getBriefing(widget.briefingId)
        .then((briefing) => briefing?.name ?? 'ERROR FETCHING NAME');
    final newName = await PppEntryDialog(
      title: I18n.of(context).briefingNewNameTitle,
      currentValue: currentName,
      hint: I18n.of(context).briefingNewNameHint.toUpperCase(),
      negativeButtonText:
          I18n.of(context).briefingDialogNegativeButtonText.toUpperCase(),
      positiveButtonText:
          I18n.of(context).briefingRenameDialogPositiveButtonText.toUpperCase(),
    ).show(context);
    if (newName != null && newName != '') {
      repository.renameBriefing(widget.briefingId, newName);
    }
  }
}
