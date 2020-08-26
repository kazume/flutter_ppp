import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/colored_safe_area.dart';
import 'package:ppp/ui/common/error_container.dart';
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
      child: Theme(
        data: Theme.of(context).copyWith(scaffoldBackgroundColor: Colors.white),
        child: Scaffold(
          appBar: PppAppBar(),
          body: _buildCards(context),
        ),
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
          SlideWidgetFactory.getDefaultNameFor(context: context, type: type),
          null,
        );
        Navigator.of(context).pop(true);
      },
    );
  }

  Widget _buildCards(BuildContext context) {
    final list = SlideType.values
        .map((e) => _buildCardFor(context, e))
        .where((element) => (element as GestureDetector).child is SummaryWidget)
        .toList();
    list.sort(
      (a, b) => ((a as GestureDetector).child as SummaryWidget)
          .title
          .compareTo(((b as GestureDetector).child as SummaryWidget).title),
    );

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
              children: list
                  .where((widget) =>
                      !((widget as GestureDetector).child is ErrorContainer))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
