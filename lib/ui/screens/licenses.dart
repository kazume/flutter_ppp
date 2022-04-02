import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/fullscreen_dialog_frame.dart';
import 'package:rxdart/rxdart.dart';

class LicensesScreen extends StatelessWidget {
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
                'THIRD-PARTY', // TODO: I18n
                style: GoogleFonts.oswald(
                  fontWeight: FontWeight.w500,
                  fontSize: 26.0,
                ),
              ),
              VerticalSpacer(24.0),
              Text(
                'Made with love in Flutter', // TODO: I18n
                style: GoogleFonts.roboto(
                  color: ColorPalette.primaryTextColor,
                  fontWeight: FontWeight.bold,
                  fontSize: robotoStandardFontSize,
                ),
              ),
              VerticalSpacer(24.0),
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
                      '(loading)', // TODO: I18n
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
