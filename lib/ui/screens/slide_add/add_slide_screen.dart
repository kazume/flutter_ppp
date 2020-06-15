import 'package:flutter/material.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/widgets/colored_safe_area.dart';
import 'package:provider/provider.dart';

class AddSlideScreen extends StatelessWidget {
  final briefingId;

  AddSlideScreen({@required this.briefingId});

  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<Repository>(context);
    return ColoredSafeArea(
      topColor: ColorPalette.primaryColor,
      child: Scaffold(
        body: Column(
          children: <Widget>[
            Align(
              alignment: Alignment.center,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text('ADD SLIDE'),
              ),
            ),
            GestureDetector(
              onTap: () {
                repo.addTextSlideForBriefing(briefingId);
                Navigator.pop(context);
              },
              child: Card(
                child: Container(
                  height: 80,
                  width: 60,
                  child: Center(child: Text('TEXT')),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
