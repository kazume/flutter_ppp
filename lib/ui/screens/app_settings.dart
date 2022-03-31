import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/management/standard_content.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/fading_route.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/fullscreen_dialog_frame.dart';
import 'package:ppp/ui/screens/imprint.dart';
import 'package:ppp/ui/styles.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';
import 'package:url_launcher/url_launcher.dart';

class AppSettingsScreen extends StatelessWidget {
  final packageInfo = PackageInfo.fromPlatform();
  final licenseBloc = LicenseBloc();

  @override
  Widget build(BuildContext context) {
    return FullscreenDialogFrame(
      backgroundColor: ColorPalette.primaryScaffoldBackgroundColor,
      useCloseForLeading: false,
      content: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: kHorizontalContentPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                I18n.of(context).appSettingsHelp.toUpperCase(),
                style: GoogleFonts.oswald(
                  fontWeight: FontWeight.w500,
                  fontSize: 26.0,
                ),
              ),
              VerticalSpacer(24.0),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  PppIcons.ui_duplicate,
                  color: Colors.black, //ColorPalette.accentColor,
                ),
                title: Text(I18n.of(context).appSettingsReloadMessage,
                    style: TextStyle(fontSize: robotoStandardFontSize)),
                onTap: () async {
                  final repo = Provider.of<Repository>(context, listen: false);
                  await StandardContent.addSampleBriefing(repo);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.all(0.0),
                leading: Icon(
                  PppIcons.ui_help,
                  color: Colors.black,
                ),
                title: Text(
                  I18n.of(context).briefingHelpTitle,
                  style: TextStyle(fontSize: robotoStandardFontSize),
                ),
                onTap: () {
                  Navigator.of(context).push(
                    FadingRoute(
                      widget: FullscreenDialogFrame(
                        title: 'QUICK HELP',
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
              VerticalSpacer(24.0),
              Text(
                I18n.of(context).appSettingsAbout.toUpperCase(),
                style: GoogleFonts.oswald(
                  fontWeight: FontWeight.w500,
                  fontSize: 26.0,
                ),
              ),
              VerticalSpacer(24.0),
              FutureBuilder<PackageInfo>(
                future: packageInfo,
                builder: (_, snapshot) {
                  var version =
                      '${snapshot.data?.version ?? ''}+${snapshot.data?.buildNumber ?? ''}';
                  return HeaderContentTile(
                    headerWidget: Text('App version'), // TODO: I18n
                    contentWidgets: [
                      Text(version),
                    ],
                  );
                },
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
              VerticalSpacer(12.0),
              GestureDetector(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  child:
                      HeaderContentTile(headerWidget: Text('Legal & imprint')),
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => ImprintScreen()),
                  );
                },
              ),
              /*VerticalSpacer(12.0),
              HeaderContentTile(
                headerWidget: Text('Idea, concept, design, development'),
                contentWidgets: [
                  Text('iService - Advertising agency / Vienna'),
                  MarkdownBody(
                    data: "[www.iservice.at](https://www.iservice.at)",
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
                  Text('© iService - Advertising agency / Vienna, 2022'),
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
              VerticalSpacer(24.0),
              HeaderContentTile(
                headerWidget: Text('Made with love in Flutter'),
                contentWidgets: [],
              ),*/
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
              /*StreamBuilder<List<LicenseEntry>>(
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
              ),*/
            ],
          ),
        ),
      ),
    );
  }
}

class HeaderContentTile extends StatelessWidget {
  final Widget headerWidget;
  final List<Widget>? contentWidgets;

  HeaderContentTile({
    required this.headerWidget,
    this.contentWidgets,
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
        contentWidgets != null ? VerticalSpacer(4.0) : Container(),
        _buildContentWidget(),
      ],
    );
  }

  Widget _buildContentWidget() {
    return contentWidgets != null
        ? ColumnBuilder(
            crossAxisAlignment: CrossAxisAlignment.start,
            itemCount: contentWidgets?.length ?? 0,
            itemBuilder: (_, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 2.0),
                child: DefaultTextStyle(
                  style: GoogleFonts.roboto(
                    color: ColorPalette.primaryTextColor,
                    fontSize: robotoStandardFontSize,
                  ),
                  child: contentWidgets?.elementAt(index) ?? Container(),
                ),
              );
            },
          )
        : Container();
  }
}

class LicenseBloc {
  final _licenses = BehaviorSubject.seeded(<LicenseEntry>[]);

  ValueStream<List<LicenseEntry>> get licenses => _licenses.stream;

  LicenseBloc() {
    _init();
  }

  Future<void> _init() async {
    // it's a hack (!) to prevent laggy screen transitions
    await Future.delayed(Duration(milliseconds: 500));
    final list = await LicenseRegistry.licenses.toList();
    _licenses.add(list);
  }

  void dispose() {
    _licenses.close();
  }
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
