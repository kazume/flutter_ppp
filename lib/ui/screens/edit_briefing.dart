import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_mailer/flutter_mailer.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/management/data_file.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/fullscreen_dialog_frame.dart';
import 'package:provider/provider.dart';

class EditBriefingScreen extends StatefulWidget {
  final Briefing briefing;

  EditBriefingScreen({@required this.briefing});

  @override
  _EditBriefingScreenState createState() => _EditBriefingScreenState();
}

class _EditBriefingScreenState extends State<EditBriefingScreen> {
  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<Repository>(context);
    final dateFormat = DateFormat.yMMMd().add_Hm();

    return FullscreenDialogFrame(
      title: 'BRIEFING SETTINGS',
      content: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: kHorizontalContentPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              StreamBuilder<String>(
                  stream: repo
                      .watchBriefing(widget.briefing.id)
                      .map((briefing) => briefing.name),
                  builder: (context, snapshot) {
                    return Text(
                      snapshot.data ?? 'null',
                      style: GoogleFonts.oswald(fontSize: 30.0),
                    );
                  }),
              VerticalSpacer(16.0),
              DefaultTextStyle(
                style: GoogleFonts.roboto(fontSize: 12.0, color: Colors.black),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('started:'),
                        Text('last edit:'),
                      ],
                    ),
                    SizedBox(width: 6.0),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(dateFormat.format(widget.briefing.createdAt)),
                        Text(dateFormat.format(widget.briefing.lastEdit)),
                      ],
                    )
                  ],
                ),
              ),
              VerticalSpacer(16.0),
              ListTile(
                contentPadding: EdgeInsets.all(0.0),
                leading: Icon(
                  PppIcons.ui_edit,
                  color: Colors.black,
                ),
                title: Text('Rename'),
                onTap: () async {
                  final newName = await _showRenameDialog();
                  // TODO: disable rename button for these cases
                  if (newName != null && newName != '') {
                    repo.renameBriefing(widget.briefing.id, newName);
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
                  title: Text('E-Mail'),
                  onTap: () async {
                    print('generating file...');
                    final file = await DataFile.generate(
                        repository: repo, briefingId: widget.briefing.id);
                    print('file complete - let\'s send it');
                    final mailOptions = MailOptions(
                      subject: 'Your PPP Briefing "${widget.briefing.name}"',
                      body:
                          'Please find attached a copy of your work on ${widget.briefing.name}',
                      attachments: [file.path],
                    );
                    try {
                      await FlutterMailer.send(mailOptions);
                    } on PlatformException catch (e) {
                      if ('UNAVAILABLE' == e.code) {
                        Scaffold.of(ctx).showSnackBar(SnackBar(
                          content: Text('no mailer found'),
                          backgroundColor: ColorPalette.cheatSheet1,
                        ));
                      }
                    }
                  },
                ),
              ),
              ListTile(
                contentPadding: EdgeInsets.all(0.0),
                leading: Icon(
                  PppIcons.ui_share,
                  color: Colors.grey,
                ),
                title: Text('Share', style: TextStyle(color: Colors.grey)),
              ),
              ListTile(
                contentPadding: EdgeInsets.all(0.0),
                leading: Icon(
                  Icons.cloud_upload,
                  color: Colors.grey,
                ),
                title: Text('Upload to DropBox',
                    style: TextStyle(color: Colors.grey)),
              ),
              ListTile(
                contentPadding: EdgeInsets.all(0.0),
                leading: Icon(
                  PppIcons.ui_delete,
                  color: ColorPalette.accentColor,
                ),
                title: Text('Delete (without confirmation!)'),
                onTap: () async {
                  final isDeleted =
                      await repo.deleteBriefing(widget.briefing.id);
                  if (isDeleted) {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  }
                },
              ),
            ],
          ),
        ),
      ),
      subtitle: '', // TODO make non-required?
    );
  }

  // TODO: generalise method
  Future<String> _showRenameDialog() async {
    return await showDialog(
      context: context,
      builder: (context) {
        final textFieldController = TextEditingController();
        return AlertDialog(
          shape: pppDialogShape,
          title: Text(
            'New name',
            style: GoogleFonts.roboto(
              textStyle: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          content: Theme(
            data: Theme.of(context).copyWith(primaryColor: Colors.black26),
            child: TextField(
              decoration: InputDecoration(
                hintText: "MY AWESOME NAME",
              ),
              textCapitalization: TextCapitalization.characters,
              style: GoogleFonts.oswald(
                textStyle: TextStyle(
                  fontSize: 16.0,
                ),
              ),
              controller: textFieldController,
              autofocus: true,
            ),
          ),
          actions: [
            FlatButton(
              child: Text(
                'CANCEL',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: ColorPalette.secondaryTextColor,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
            FlatButton(
              child: Text(
                'RENAME',
                style: GoogleFonts.roboto(
                  textStyle: TextStyle(
                    color: ColorPalette.accentColor,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              onPressed: () =>
                  Navigator.of(context).pop(textFieldController.text),
            ),
          ],
        );
      },
    );
  }
}
