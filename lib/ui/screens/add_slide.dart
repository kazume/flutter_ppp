import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/app_settings.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/colored_safe_area.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';

const smallThreshold = 500.0;
const mediumThreshold = 1000.0;
const smallNumberOfCardsInRow = 2;
const mediumNumberOfCardsInRow = 3;
const largeNumberOfCardsInRow = 6;

class AddSlideScreen extends StatelessWidget {
  final briefingId;

  AddSlideScreen({required this.briefingId});

  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.of(context).size.width;
    int numberOfCardsInRow = _getNumberOfCardsInRow(
      MediaQuery.of(context).size.width,
    );
    print('screen width = $isLargeScreen');
    return ColoredSafeArea(
      bottomColor: ColorPalette.primaryColor,
      child: Theme(
        data: Theme.of(context).copyWith(scaffoldBackgroundColor: Colors.white),
        child: Scaffold(
          appBar: PppAppBar(showLeading: true),
          body: _buildCards(context, numberOfCardsInRow),
        ),
      ),
    );
  }

  Widget _buildCards(BuildContext context, int numberOfCardsInRow) {
    final List<SummaryWidget> summaryWidgets = AppSettings()
        .availableSlideTypes
        .map((slideType) => _buildCardFor(context, slideType))
        .where((element) => element is SummaryWidget)
        .toList()
        .cast();
    summaryWidgets.sort();

    return Column(
      children: [
        Text(
          I18n.of(context).addSlideTitle.toUpperCase(),
          style: GoogleFonts.oswald(
            fontSize: 26.0,
            fontWeight: FontWeight.w500,
          ),
        ),
        VerticalSpacer(18.0),
        Expanded(
          child: GridView.count(
            padding: const EdgeInsets.symmetric(
              vertical: 20.0,
              horizontal: 40.0,
            ),
            crossAxisCount: numberOfCardsInRow,
            childAspectRatio: 0.75,
            mainAxisSpacing: 15.0,
            crossAxisSpacing: 25.0,
            children: summaryWidgets,
          ),
        ),
      ],
    );
  }

  Widget _buildCardFor(BuildContext context, SlideType type) {
    final repo = Provider.of<Repository>(context);
    return SlideWidgetFactory.getSummaryWidgetFor(
      context: context,
      type: type,
      onTap: () async {
        await repo.addSlideForBriefing(
          briefingId,
          type,
          SlideWidgetFactory.getDefaultNameFor(
            context: context,
            type: type,
          ),
        );
        Navigator.of(context).pop(true);
      },
    );
  }

  int _getNumberOfCardsInRow(double width) {
    if (width > mediumThreshold) return largeNumberOfCardsInRow;
    if (width > smallThreshold) return mediumNumberOfCardsInRow;
    return smallNumberOfCardsInRow;
  }
}
