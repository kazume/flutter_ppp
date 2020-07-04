import 'package:flutter/material.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/widgets/colored_safe_area.dart';
import 'package:ppp/ui/widgets/slides/slide_widget_factory.dart';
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
          body: _buildCards(context),
        ),
      ),
    );
  }

  Widget _buildCards(BuildContext context) {
    final list =
        SlideType.values.map((e) => _buildCardFor(context, e)).toList();

    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: GridView.count(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        mainAxisSpacing: 15.0,
        crossAxisSpacing: 25.0,
        children: list
            .where((e) => !((e as GestureDetector)?.child is Placeholder))
            .toList(),
      ),
    );
  }

  Widget _buildCardFor(BuildContext context, SlideType type) {
    final repo = Provider.of<Repository>(context);
    return GestureDetector(
      onTap: () {
        repo.addSlideForBriefing(briefingId, type);
        Navigator.pop(context);
      },
      child: SlideWidgetFactory.getSummaryWidgetFor(type: type),
    );
  }
}
