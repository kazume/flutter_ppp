import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:package_info/package_info.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/numbers_to_words.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/fading_route.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/bottom_bar_frame.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/ppp_dialogs.dart';
import 'package:ppp/ui/screens/briefing.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Repository _repository;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return BottomBarFrame.home(
      appBar: PppAppBar(
        title: StreamBuilder<int>(
          stream: _repository.watchAllBriefings().map((list) => list.length),
          builder: (context, snapshot) {
            final word = NumbersToWords.getString(context, (snapshot.data ?? 0))
                .toUpperCase();
            final briefingString = snapshot.data == 1
                ? I18n.of(context).briefingWordSingular.toUpperCase()
                : I18n.of(context).briefingWordPlural.toUpperCase();
            return Text(
              '$word $briefingString',
              style: GoogleFonts.oswald(
                textStyle: TextStyle(
                  fontSize: oswaldStandardFontSize,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          },
        ),
      ),
      content: SingleChildScrollView(
        physics: AlwaysScrollableScrollPhysics(),
        child: StreamBuilder<List<Briefing>>(
          stream: _repository.watchAllBriefings(), //_overviewBloc.briefings,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Container(
                constraints: BoxConstraints(minHeight: screenHeight - kToolbarHeight),
                child: ColumnBuilder(
                  itemBuilder: (BuildContext context, int index) {
                    return _buildBriefingTile(snapshot.data[index], index);
                  },
                  itemCount: snapshot.data.length,
                ),
              );
              //return ListView.builder(
              //  shrinkWrap: true,
              //  itemCount: snapshot.data.length,
              //  itemBuilder: (BuildContext context, int index) {
              //    return _buildBriefingTile(snapshot.data[index], index);
              //  },
              //);
            }
            return Container(child: Text('no data - for debug'));
          },
        ),
      ),
      fabIcon: Icon(
        Icons.add,
        color: ColorPalette.homeScreenFabIconColor,
        size: 34,
      ),
      fabBackgroundColor: ColorPalette.homeScreenFabColor,
      fabAction: () async {
        final name = await PppEntryDialog(
          title: I18n.of(context).briefingNewNameTitle,
          hint: I18n.of(context).briefingNewNameHint.toUpperCase(),
          positiveButtonText: I18n.of(context)
              .briefingCreateDialogPositiveButtonText
              .toUpperCase(),
          negativeButtonText:
              I18n.of(context).briefingDialogNegativeButtonText.toUpperCase(),
        ).show(context);
        if (name != null) {
          _repository.createBriefing(name);
        }
      },
      bottomAppBar: PppBottomAppBar.white(
        //leftIconButton: IconButton(
        //  icon: Icon(
        //    PppIcons.ui_settings,
        //    color: ColorPalette.primaryBottomBarIconColor,
        //    size: kHomeScreenBottomBarIconSize,
        //  ),
        //  onPressed: () {},
        //),
        rightIconButton: IconButton(
          icon: Icon(
            PppIcons.ui_help,
            color: ColorPalette.primaryBottomBarIconColor,
            size: kHomeScreenBottomBarIconSize,
          ),
          onPressed: _showAbout,
        ),
      ),
    );
  }

  void _showAbout() async {
    final packageInfo = await PackageInfo.fromPlatform();
    PppConfirmationDialog(
      title: 'App info',
      positiveButtonText: 'OK',
      negativeButtonText: '',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Version:'), Text(packageInfo.version)],
          ),
          SizedBox(height: 8.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Build:'), Text(packageInfo.buildNumber)],
          )
        ],
      ),
    ).show(context);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _repository = Provider.of<Repository>(context);
  }

  Widget _buildBriefingTile(Briefing briefing, int index) {
    final backgroundColor = index.isEven
        ? ColorPalette.evenBackgroundColor
        : ColorPalette.oddBackgroundColor;
    final slidesWord = briefing.numberOfSlides == 1
        ? I18n.of(context).slideWordSingular
        : I18n.of(context).slideWordPlural;
    return GestureDetector(
      onTap: () {
        Navigator.of(context)
            .push(FadingRoute(widget: BriefingScreen(briefingId: briefing.id)));
      },
      child: Container(
        height: 210,
        color: backgroundColor,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 36),
                child: Text(
                  briefing.name.toUpperCase(),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 2,
                  style: GoogleFonts.oswald(
                    textStyle: TextStyle(
                      fontSize: 34.0,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
              ),
              Positioned(
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 27.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${briefing.numberOfSlides} $slidesWord',
                          style: GoogleFonts.oswald(
                            textStyle: TextStyle(
                              fontSize: 18.0,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Row(
                          children: <Widget>[
                            Text(
                              '${I18n.of(context).briefingLastEdit} ${DateFormat('dd.MM.yyyy').format(briefing.lastEdit ?? DateTime.fromMillisecondsSinceEpoch(0))}',
                              style: GoogleFonts.roboto(
                                textStyle: TextStyle(
                                  fontSize: robotoStandardFontSize,
                                  //fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
