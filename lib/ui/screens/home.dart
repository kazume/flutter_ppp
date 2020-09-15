import 'dart:async';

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
import 'package:ppp/ui/elements/bottom_bar_frame.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/ppp_dialogs.dart';
import 'package:ppp/ui/screens/briefing.dart';
import 'package:provider/provider.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'package:rxdart/rxdart.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeScreenBloc _overviewBloc;

  StreamSubscription _intentDataStreamSubscription;
  String _sharedText;
  List<SharedMediaFile> _sharedFiles;
  @override
  void initState() {
    super.initState();

    //TODO: replace this copy&pasted with what's really needed and adapt quotes
    //TODO: find out why file sharing is off by 1 ! (the filename is from before)

    // For sharing images coming from outside the app while the app is in the memory
    _intentDataStreamSubscription = ReceiveSharingIntent.getMediaStream()
        .listen((List<SharedMediaFile> value) {
      setState(() {
        print("Shared:" + (_sharedFiles?.map((f) => f.path)?.join(",") ?? ""));
        _sharedFiles = value;
      });
    }, onError: (err) {
      print("getIntentDataStream error: $err");
    });

    // For sharing images coming from outside the app while the app is closed
    ReceiveSharingIntent.getInitialMedia().then((List<SharedMediaFile> value) {
      setState(() {
        print("Shared:" + (_sharedFiles?.map((f) => f.path)?.join(",") ?? ""));
        _sharedFiles = value;
      });
    });

    // For sharing or opening urls/text coming from outside the app while the app is in the memory
    _intentDataStreamSubscription =
        ReceiveSharingIntent.getTextStream().listen((String value) {
      setState(() {
        print("SharedText: $value");
        _sharedText = value;
      });
    }, onError: (err) {
      print("getLinkStream error: $err");
    });

    // For sharing or opening urls/text coming from outside the app while the app is closed
    ReceiveSharingIntent.getInitialText().then((String value) {
      setState(() {
        print("SharedText: $value");
        _sharedText = value;
      });
    });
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
            final briefingString = //TODO: appending 's' needs to be fixed for i18n
                '${I18n.of(context).briefing}${snapshot.data == 1 ? '' : 'S'}'
                    ?.toUpperCase();
            return Text(
              '$word $briefingString',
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
        color: ColorPalette.homeScreenFabIconColor,
      ),
      fabBackgroundColor: ColorPalette.homeScreenFabColor,
      fabAction: () async {
        final name = await PppEntryDialog(
          //TODO i18n
          title: 'New briefing',
          hint: 'MY AWESOME NAME',
          positiveButtonText: 'CREATE',
          negativeButtonText: 'CANCEL',
        ).show(context);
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

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _overviewBloc = HomeScreenBloc(Provider.of<Repository>(context));
  }

  @override
  void dispose() {
    _overviewBloc.dispose();
    _intentDataStreamSubscription?.cancel();
    super.dispose();
  }

  Widget _buildBriefingTile(Briefing briefing, int index) {
    final backgroundColor = index.isEven
        ? ColorPalette.evenBackgroundColor
        : ColorPalette.oddBackgroundColor;
    final slidesWord =
        briefing.numberOfSlides == 1 ? 'SLIDE' : 'SLIDES'; //TODO i18n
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
                            // TODO: I18n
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
