import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/fullscreen_dialog_frame.dart';
import 'package:ppp/ui/styles.dart';
import 'package:rxdart/rxdart.dart';
import 'package:url_launcher/url_launcher.dart';

class AppSettingsScreen extends StatelessWidget {
  final packageInfo = PackageInfo.fromPlatform();
  final licenseBloc = LicenseBloc();

  @override
  Widget build(BuildContext context) {
    return FullscreenDialogFrame(
      title: I18n.of(context).appSettingsTitle.toUpperCase(),
      content: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: kHorizontalContentPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Row(
                  children: [
                    Icon(
                      PppIcons.ui_duplicate,
                      color: ColorPalette.accentColor,
                    ),
                    HorizontalSpacer(12.0),
                    Text(
                      I18n.of(context).appSettingsReloadMessage,
                      style: editableRobotoStyle.copyWith(height: 1),
                    ),
                  ],
                ),
              ),
              VerticalSpacer(24.0),
              FutureBuilder<PackageInfo>(
                future: packageInfo,
                builder: (_, snapshot) {
                  return HeaderContentTile(
                    headerWidget: Text('App version'), // TODO: I18n
                    contentWidgets: [
                      Text('${snapshot.data?.version ?? ''}'),
                      // TODO: I18n
                      //Text('Build: ${snapshot.data?.buildNumber ?? ''}'),
                      // TODO: I18n
                    ],
                  );
                },
              ),
              VerticalSpacer(24.0),
              HeaderContentTile(
                headerWidget: Text('Idea, concept, design, development'),
                contentWidgets: [
                  Text('iService & WidgetWorkshop'),
                  MarkdownBody(
                    data: "[iservice.at](https://www.iservice.at)",
                    styleSheet: markdownStyleSheet,
                    onTapLink: (text, href, title) {
                      if (href != null) {
                        launch(href);
                      }
                    },
                  ),
                ],
              ),
              VerticalSpacer(24.0),
              HeaderContentTile(
                headerWidget: Text('Made with love in Flutter'),
                contentWidgets: [
                  Row(
                    children: [
                      Text('Christoph '),
                      Icon(
                        Icons.favorite,
                        color: ColorPalette.primaryTextColor,
                        size: 16.0,
                      ),
                      Text(' Egon '),
                      Icon(
                        Icons.favorite,
                        color: ColorPalette.primaryTextColor,
                        size: 16.0,
                      ),
                      Text(' Oliver'),
                    ],
                  )
                ],
              ),
              VerticalSpacer(24.0),
              HeaderContentTile(
                headerWidget: Text(I18n.of(context).appSettingsFeedbackTitle),
                contentWidgets: [
                  MarkdownBody(
                    data: "[oo@iservice.at](mailto:oo@iservice.at)",
                    styleSheet: markdownStyleSheet,
                    onTapLink: (text, href, title) {
                      if (href != null) {
                        launch(href);
                      }
                    },
                  ),
                ],
              ),
              VerticalSpacer(24.0),
              HeaderContentTile(
                headerWidget: Text(I18n.of(context).appSettingsCopyrightTitle),
                contentWidgets: [
                  MarkdownBody(
                    data:
                        "[www.iservice.at/en/impressum](https://www.iservice.at/en/impressum)",
                    styleSheet: markdownStyleSheet,
                    onTapLink: (text, href, title) {
                      if (href != null) {
                        launch(href);
                      }
                    },
                  ),
                ],
              ),
              //VerticalSpacer(24.0),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Row(
                  children: [
                    Text(
                      I18n.of(context).appSettingsLicensesTitle,
                      style: nonEditableRobotoStyle.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              StreamBuilder<List<LicenseEntry>>(
                stream: licenseBloc.licenses,
                builder: (context, snapshot) {
                  if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                    final list = snapshot.data!;
                    return ColumnBuilder(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      itemBuilder: (BuildContext context, int index) {
                        return LicenseEntryWidget(list[index]);
                      },
                      itemCount: list.length,
                    );
                  } else {
                    return Text(
                      '(loading)',
                      style: GoogleFonts.roboto(
                        color: ColorPalette.primaryTextColor,
                        fontSize: robotoStandardFontSize,
                      ),
                    );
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

class HeaderContentTile extends StatelessWidget {
  final Widget headerWidget;
  final List<Widget> contentWidgets;

  HeaderContentTile({
    required this.headerWidget,
    required this.contentWidgets,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DefaultTextStyle(
          style: GoogleFonts.roboto(
            color: ColorPalette.primaryTextColor,
            fontWeight: FontWeight.bold,
            fontSize: robotoStandardFontSize,
          ),
          child: headerWidget,
        ),
        VerticalSpacer(4.0),
        _buildContentWidget(),
      ],
    );
  }

  Widget _buildContentWidget() {
    return ColumnBuilder(
      crossAxisAlignment: CrossAxisAlignment.start,
      itemCount: contentWidgets.length,
      itemBuilder: (_, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 2.0),
          child: DefaultTextStyle(
            style: GoogleFonts.roboto(
              color: ColorPalette.primaryTextColor,
              fontSize: robotoStandardFontSize,
            ),
            child: contentWidgets[index],
          ),
        );
      },
    );
  }
}

class LicenseBloc {
  final _licenses = BehaviorSubject.seeded(<LicenseEntry>[]);

  ValueStream<List<LicenseEntry>> get licenses => _licenses.stream;

  LicenseBloc() {
    _init();
  }

  Future<void> _init() async {
    print('init');
    compute(_generateLicenses, LicenseRegistry.licenses);
    final list = await LicenseRegistry.licenses.toList();
    _licenses.add(list);
  }

  void dispose() {
    _licenses.close();
  }
}

Future<List<LicenseEntry>> _generateLicenses(
    Stream<LicenseEntry> stream) async {
  LicenseRegistry.licenses.asyncMap((entry) {
    print('entry = $entry');
  });

  //stream.toList().then((list) => print('list length = ${list.length}'));
  return <LicenseEntry>[];
}

class LicenseEntryWidget extends StatelessWidget {
  final LicenseEntry licenseEntry;

  LicenseEntryWidget(this.licenseEntry);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            licenseEntry.packages.first,
            style: TextStyle(
              color: ColorPalette.primaryTextColor,
              fontWeight: FontWeight.bold,
              fontSize: 11.0,
            ),
          ),
        ),
        ColumnBuilder(
          crossAxisAlignment: CrossAxisAlignment.start,
          itemCount: licenseEntry.paragraphs.length,
          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                licenseEntry.paragraphs.toList()[index].text,
                style: TextStyle(
                  color: ColorPalette.primaryTextColor,
                  fontSize: 11.0,
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
