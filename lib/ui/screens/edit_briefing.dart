import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mailer/flutter_mailer.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/management/data_file.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/fullscreen_dialog_frame.dart';
import 'package:ppp/ui/elements/ppp_dialogs.dart';
import 'package:provider/provider.dart';

class EditBriefingScreen extends StatefulWidget {
  final int briefingId;

  EditBriefingScreen({@required this.briefingId});

  @override
  _EditBriefingScreenState createState() => _EditBriefingScreenState();
}

class _EditBriefingScreenState extends State<EditBriefingScreen> {
  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<Repository>(context);
    final dateFormat = DateFormat.yMMMd().add_Hm();

    return FullscreenDialogFrame(
      title: I18n.of(context).briefingOptionsTitle.toUpperCase(),
      content: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: kHorizontalContentPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StreamBuilder<String>(
                  stream: repo
                      .watchBriefing(widget.briefingId)
                      .map((briefing) => briefing.name),
                  builder: (context, snapshot) {
                    return Text(
                      snapshot.data ?? '',
                      style: GoogleFonts.oswald(
                        fontWeight: FontWeight.w300,
                        fontSize: 30.0,
                      ),
                    );
                  }),
              VerticalSpacer(24.0),
              DefaultTextStyle(
                style: GoogleFonts.roboto(fontSize: 12.0, color: Colors.black),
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
                    StreamBuilder<Briefing>(
                        stream: repo.watchBriefing(widget.briefingId),
                        builder: (context, briefingSnapshot) {
                          final briefing = briefingSnapshot.data;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(briefing != null
                                  ? dateFormat.format(briefing.createdAt)
                                  : '-'),
                              VerticalSpacer(4.0),
                              Text(briefing != null
                                  ? dateFormat.format(briefing.lastEdit)
                                  : '-'),
                            ],
                          );
                        })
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
                onTap: () async {
                  final currentName = await repo
                      .getBriefing(widget.briefingId)
                      .then((briefing) => briefing.name);
                  final newName = await PppEntryDialog(
                    title: I18n.of(context).briefingNewNameTitle,
                    currentValue: currentName,
                    hint: I18n.of(context).briefingNewNameHint.toUpperCase(),
                    negativeButtonText: I18n.of(context)
                        .briefingDialogNegativeButtonText
                        .toUpperCase(),
                    positiveButtonText: I18n.of(context)
                        .briefingRenameDialogPositiveButtonText
                        .toUpperCase(),
                  ).show(context);
                  if (newName != null && newName != '') {
                    repo.renameBriefing(widget.briefingId, newName);
                  }
                },
              ),
              Builder(
                builder: (ctx) => ListTile(
                  contentPadding: EdgeInsets.all(0.0),
                  leading: Icon(
                    PppIcons.ui_send,
                    color: Colors.black,
                  ),
                  title: Text(I18n.of(context).briefingEmailTitle),
                  onTap: () async {
                    print('generating file...');
                    final file = await DataFile.generate(
                        repository: repo, briefingId: widget.briefingId);
                    final briefing = await repo.getBriefing(widget.briefingId);
                    print('file complete - let\'s send it');
                    final mailOptions = MailOptions(
                      subject:
                          '${I18n.of(context).briefingEmailSubject} ${briefing.name}',
                      body:
                          '${I18n.of(context).briefingEmailBody} ${briefing.name}',
                      attachments: [file.path],
                    );
                    try {
                      await FlutterMailer.send(mailOptions);
                    } on PlatformException catch (e) {
                      if ('UNAVAILABLE' == e.code) {
                        Scaffold.of(ctx).showSnackBar(
                          SnackBar(
                            content: Text(
                              I18n.of(context).briefingEmailNoMailerFound,
                            ),
                            backgroundColor: ColorPalette.accentColor,
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    }
                  },
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.all(0.0),
                leading: Icon(
                  PppIcons.ui_share,
                  color: Theme.of(context).disabledColor,
                ),
                title: Text(
                  I18n.of(context).briefingShare,
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.all(0.0),
                leading: Icon(
                  Icons.cloud_upload,
                  color: Theme.of(context).disabledColor,
                ),
                title: Text(
                  'Upload to DropBox',
                  style: TextStyle(
                    color: Theme.of(context).disabledColor,
                  ),
                ),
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
                        .briefingDeleteDialogTitle
                        .toUpperCase(),
                    negativeButtonText: I18n.of(context)
                        .briefingDialogNegativeButtonText
                        .toUpperCase(),
                    contentText:
                        I18n.of(context).briefingDeleteDialogContentText,
                  ).show(context);
                  if (shouldBeDeleted) {
                    final isDeleted =
                        await repo.deleteBriefing(widget.briefingId);
                    if (isDeleted) {
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
