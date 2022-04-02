import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/app/preferences.dart';
import 'package:ppp/data/management/standard_content.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/fading_route.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/fullscreen_dialog_frame.dart';
import 'package:ppp/ui/screens/imprint.dart';
import 'package:ppp/ui/screens/licenses.dart';
import 'package:ppp/ui/styles.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class AppSettingsScreen extends StatelessWidget {
  final packageInfo = PackageInfo.fromPlatform();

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
              VerticalSpacer(12.0),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  I18n.of(context).appSettingsFeedbackTitle,
                  style: GoogleFonts.roboto(
                    color: ColorPalette.primaryTextColor,
                    fontWeight: FontWeight.bold,
                    fontSize: robotoStandardFontSize,
                  ),
                ),
                subtitle: Text(
                  'drop us a line', // TODO: I18n
                  style: GoogleFonts.roboto(
                    color: ColorPalette.primaryTextColor,
                    fontSize: robotoStandardFontSize,
                  ),
                ),
                onTap: () async {
                  final packageInfo = await Preferences().packageInfo();
                  final appVersion = packageInfo.version;
                  final osVersion = await Preferences().osVersion();
                  final deviceModel = await Preferences().deviceModel();
                  final Uri emailLaunchUri = Uri(
                    scheme: 'mailto',
                    path: 'oo@iservice.at,egon.zoehrer@gmail.com',
                    query: 'subject=Pitchable feedback&body=\n\n\n'
                        'App version: $appVersion\n'
                        'OS version: $osVersion\n'
                        'Device: $deviceModel',
                  );
                  await launch(emailLaunchUri.toString());
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  'Legal & imprint', // TODO: I18n
                  style: GoogleFonts.roboto(
                    color: ColorPalette.primaryTextColor,
                    fontWeight: FontWeight.bold,
                    fontSize: robotoStandardFontSize,
                  ),
                ),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => ImprintScreen()),
                  );
                },
              ),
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
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => LicensesScreen()),
                  );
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
