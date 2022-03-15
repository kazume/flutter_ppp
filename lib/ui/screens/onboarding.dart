import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/external_intent_handler.dart';
import 'package:ppp/app/preferences.dart';
import 'package:ppp/data/management/standard_content.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/colored_safe_area.dart';
import 'package:ppp/ui/common/fading_route.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/screens/home.dart';
import 'package:provider/provider.dart';
import 'package:rxdart/rxdart.dart';
import 'package:rxdart/subjects.dart';

class OnboardingScreen extends StatefulWidget {
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();

  final _positionStream = BehaviorSubject.seeded(0.0);

  final _pages = [
    OnboardingContent(
      title: 'LIFE\'S A PITCH',
      logo: SvgPicture.asset(
        'assets/svg/pitchable_logo.svg',
        semanticsLabel: 'Pitchable',
        alignment: Alignment.centerLeft,
      ),
      content: MarkdownBody(
        styleSheet: MarkdownStyleSheet(
          p: GoogleFonts.roboto(
            height: 1.5,
            fontSize: 15.0,
          ),
          a: GoogleFonts.roboto(
            color: ColorPalette.accentColor,
            height: 1.5,
            fontSize: 15.0,
          ),
        ),
        data:
            'In a world on the hunt for the next big thing, Pitchable let\'s you **concentrate on the only thing that matters: [your idea.]()**',
      ),
    ),
    OnboardingContent(
      title: 'EASY BUT VERSATILE', //'UNIVERSAL BUT EASY',
      content: MarkdownBody(
        styleSheet: MarkdownStyleSheet(
          p: GoogleFonts.roboto(
            height: 1.5,
            fontSize: 15.0,
          ),
          a: GoogleFonts.roboto(
            color: ColorPalette.accentColor,
            height: 1.5,
            fontSize: 15.0,
          ),
        ),
        data:
            'Whether you need to convince your team or your boss, clients or investors, the bank or new team members, they all expect **a perfect, to the point Pitch Deck.**\n\n**[We help you with exactly that.]()**',
      ),
    ),
    OnboardingContent(
      title: 'QUICK START',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          MarkdownBody(
            styleSheet: MarkdownStyleSheet(
              p: GoogleFonts.roboto(
                height: 1.5,
                fontSize: 15.0,
              ),
              a: GoogleFonts.roboto(
                color: ColorPalette.accentColor,
                height: 1.5,
                fontSize: 15.0,
              ),
            ),
            data: 'There\'s a lot to explore, **yet the basics are easy.**',
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: Image.asset(
                  'assets/images/onboarding.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      _positionStream.add(_controller.page ?? 0.0);
    });
    // load sample briefing
    StandardContent.addSampleBriefing(Provider.of(context, listen: false));
  }

  @override
  Widget build(BuildContext context) {
    return ColoredSafeArea(
      topColor: ColorPalette.primaryScaffoldBackgroundColor,
      bottomColor: ColorPalette.primaryScaffoldBackgroundColor,
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: PageView(
                children: _pages,
                controller: _controller,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: kHorizontalContentPadding,
              ),
              child: StreamBuilder<double>(
                stream: _positionStream.stream,
                builder: (context, snapshot) {
                  final position = snapshot.data ?? 0.0;
                  return Stack(
                    children: [
                      _buildButtons(position),
                      _buildIndicator(position),
                    ],
                  );
                },
              ),
            ),
            VerticalSpacer(40.0),
          ],
        ),
      ),
    );
  }

  Widget _buildRightButton(double position) {
    return position != _pages.length - 1
        ? ElevatedButton(
            onPressed: _goToNextPage,
            style: ButtonStyle(
              elevation: MaterialStateProperty.resolveWith<double>(
                (_) => 0.0,
              ),
              backgroundColor: MaterialStateProperty.resolveWith<Color>(
                (_) => ColorPalette.editScreenFabColor,
              ),
            ),
            child: Icon(
              Icons.keyboard_arrow_right,
              color: ColorPalette.primaryColor,
            ),
          )
        : Container();
  }

  Widget _buildLeftButton(double position) {
    return position != _pages.length - 1
        ? TextButton(
            onPressed: _exitOnboarding,
            child: Text(
              'SKIP', // TODO: I18n
              style: TextStyle(color: ColorPalette.secondaryTextColor),
            ),
          )
        : Container();
  }

  Widget _buildButtons(double position) {
    return position == _pages.length - 1
        ? Center(
            child: ElevatedButton(
              onPressed: _exitOnboarding,
              style: ButtonStyle(
                elevation: MaterialStateProperty.resolveWith<double>(
                  (_) => 0.0,
                ),
                backgroundColor: MaterialStateProperty.resolveWith<Color>(
                  (_) => ColorPalette.editScreenFabColor,
                ),
              ),
              child: Text(
                'Let\'s start!',
                style: TextStyle(
                  color: ColorPalette.primaryColor,
                ),
              ),
            ),
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildLeftButton(position),
              _buildRightButton(position),
            ],
          );
  }

  Widget _buildIndicator(double position) {
    return position != _pages.length - 1
        ? Positioned.fill(
            child: Align(
              alignment: Alignment.center,
              child: DotsIndicator(
                decorator: DotsDecorator(
                  activeColor: ColorPalette.secondaryTextColor,
                ),
                dotsCount: _pages.length,
                position: position,
              ),
            ),
          )
        : Container();
  }

  void _goToNextPage() {
    int currentPage = _controller.page?.round() ?? 0;
    _controller.animateToPage(
      currentPage + 1,
      duration: Duration(milliseconds: 100),
      curve: Curves.linear,
    );
    setState(() {});
  }

  void _exitOnboarding() {
    Preferences().setOnboardingComplete(true);
    Navigator.of(context).pushReplacement(
        FadingRoute(widget: ExternalIntentHandler(child: HomeScreen())));
  }
}

class OnboardingContent extends StatelessWidget {
  final String title;
  final SvgPicture? logo;
  final Widget? content;

  OnboardingContent({required this.title, this.logo, this.content});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: kHorizontalContentPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VerticalSpacer(60.0),
          Text(
            title,
            style: GoogleFonts.oswald(
              fontSize: 22,
              fontWeight: FontWeight.w300,
            ),
          ),
          Divider(color: ColorPalette.dividerColor),
          VerticalSpacer(16.0),
          logo != null
              ? Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: 52.0,
                    child: logo,
                  ),
                )
              : Container(),
          VerticalSpacer(14),
          Expanded(child: content ?? Container()),
        ],
      ),
    );
  }
}
