import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/numbers_to_words.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/briefing.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/fading_route.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/bottom_bar_frame.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/screens/add_slide_screen.dart';
import 'package:ppp/ui/screens/briefing_screen.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeScreenBloc _overviewBloc;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _overviewBloc = HomeScreenBloc(Provider.of<Repository>(context));
  }

  @override
  void dispose() {
    _overviewBloc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BottomBarFrame.white(
      appBar: PppAppBar(
        title: StreamBuilder<int>(
          stream: _overviewBloc.briefings.map((event) => event.length),
          builder: (context, snapshot) {
            final word = NumbersToWords.getString(context, (snapshot.data ?? 0))
                .toUpperCase();
            final briefing =
                '${I18n.of(context).briefing}${snapshot.data == 1 ? '' : 'S'}'
                    ?.toUpperCase();
            return Text(
              '$word $briefing',
              style: GoogleFonts.oswald(
                textStyle: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          },
        ),
      ),
      content: StreamBuilder<List<Briefing>>(
        stream: _overviewBloc.briefings,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data.length,
              itemBuilder: (BuildContext context, int index) {
                return _buildBriefingTile(snapshot.data[index], index);
              },
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
      fabIcon: Icon(
        Icons.add,
        color: ColorPalette.primaryFloatingActionButtonIconColor,
      ),
      fabBackgroundColor: ColorPalette.primaryFloatingActionButtonColor,
      fabAction: () async {
        final name = await _showAddDialog();
        if (name != null) {
          _overviewBloc.repository.createBriefing(name);
        }
      },
      bottomAppBar: PppBottomAppBar.white(
        leftBottomBarIconButton: IconButton(
          icon: Icon(
            PppIcons.ui_settings,
            color: ColorPalette.primaryBottomBarIconColor,
          ),
          onPressed: () {},
        ),
        rightBottomBarIconButton: IconButton(
          icon: Icon(
            PppIcons.ui_help,
            color: ColorPalette.primaryBottomBarIconColor,
          ),
          onPressed: () {},
        ),
      ),
    );
  }

  Widget _buildBriefingTile(Briefing briefing, int index) {
    final backgroundColor = index.isEven
        ? ColorPalette.evenBackgroundColor
        : ColorPalette.oddBackgroundColor;
    final slidesWord = briefing.numberOfSlides == 1 ? 'SLIDE' : 'SLIDES';
    // TODO: remove dismissible
    return Dismissible(
      onDismissed: (_) => _overviewBloc.repository.deleteBriefing(briefing.id),
      key: Key(briefing.id.toString()),
      child: GestureDetector(
        onTap: () async {
          if (briefing.numberOfSlides == 0) {
            Navigator.of(context).push(
                FadingRoute(widget: AddSlideScreen(briefingId: briefing.id)));
          } else {
            Navigator.of(context).push(
                FadingRoute(widget: BriefingScreen(briefingId: briefing.id)));
          }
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
                        fontSize: 30.0,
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
                                fontSize: 16.0,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Row(
                            children: <Widget>[
                              Text(
                                'edited ${DateFormat('dd.MM.yyyy').format(briefing.lastEdit ?? DateTime.fromMillisecondsSinceEpoch(0))}',
                                style: GoogleFonts.roboto(
                                  textStyle: TextStyle(
                                    fontSize: 12.0,
                                    //fontWeight: FontWeight.w300,
                                  ),
                                ),
                              ),
                              SizedBox(width: 10.0),
                              Icon(
                                briefing.starred == true
                                    ? Icons.star
                                    : Icons.star_border,
                                size: 14.0,
                                color: ColorPalette.secondaryTextColor,
                              )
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
      ),
    );
  }

  Future<String> _showAddDialog() async {
    return await showDialog(
      context: context,
      builder: (context) {
        final textFieldController = TextEditingController();
        return AlertDialog(
          shape: pppDialogShape,
          title: Text(
            'New briefing',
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
                'CREATE',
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

class HomeScreenBloc {
  final _briefings = BehaviorSubject<List<Briefing>>();
  final Repository repository;

  HomeScreenBloc(this.repository) {
    repository
        .watchAllBriefings()
        .listen((briefingList) => _briefings.add(briefingList));
  }

  ValueStream<List<Briefing>> get briefings => _briefings.stream;

  void dispose() {
    _briefings.close();
  }
}
