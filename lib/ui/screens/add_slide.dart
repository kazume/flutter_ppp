import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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

class AddSlideScreen extends StatelessWidget {
  final briefingId;

  AddSlideScreen({@required this.briefingId});

  @override
  Widget build(BuildContext context) {
    return ColoredSafeArea(
      topColor: ColorPalette.primaryColor,
      bottomColor: ColorPalette.primaryColor,
      child: Theme(
        data: Theme.of(context).copyWith(scaffoldBackgroundColor: Colors.white),
        child: Scaffold(
          appBar: PppAppBar(),
          body: _buildCards(context),
        ),
      ),
    );
  }

  Widget _buildCards(BuildContext context) {
    final List<SummaryWidget> summaryWidgets = SlideType.values
        .map((slideType) => _buildCardFor(context, slideType))
        .where((element) => element is SummaryWidget)
        .toList()
        .cast();
    summaryWidgets.sort((summaryWidgetA, summaryWidgetB) {
      return summaryWidgetA.title.compareTo(summaryWidgetB.title.toUpperCase());
    });

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Column(
        children: <Widget>[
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
              crossAxisCount: 2,
              childAspectRatio: 0.75,
              mainAxisSpacing: 15.0,
              crossAxisSpacing: 25.0,
              children: summaryWidgets,
            ),
          ),
          VerticalSpacer(18.0), // TODO: move into grid view
        ],
      ),
    );
  }

  Widget _buildCardFor(BuildContext context, SlideType type) {
    final repo = Provider.of<Repository>(context);
    return SlideWidgetFactory.getSummaryWidgetFor(
      context: context,
      type: type,
      onTap: () {
        repo.addSlideForBriefing(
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
}
