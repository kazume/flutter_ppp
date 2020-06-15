import 'package:flutter/material.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/screens/briefing/briefing_bloc.dart';
import 'package:ppp/ui/widgets/colored_safe_area.dart';
import 'package:provider/provider.dart';

class BriefingScreen extends StatefulWidget {
  final int briefingId;

  BriefingScreen({Key key, this.briefingId}) : super(key: key);

  @override
  _BriefingScreenState createState() => _BriefingScreenState();
}

class _BriefingScreenState extends State<BriefingScreen> {
  final pageController = PageController();
  Repository repository;
  BriefingBloc briefingBloc;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    repository = Provider.of<Repository>(context);
    briefingBloc = BriefingBloc(
      repository: repository,
      briefingId: widget.briefingId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredSafeArea(
      topColor: ColorPalette.primaryColor,
      child: Scaffold(
        body: StreamBuilder<List<Slide>>(
            stream: briefingBloc.slides,
            builder: (context, snapshot) {
              if (!snapshot.hasData) return Container();
              return PageView(
                controller: pageController,
                children: snapshot.data
                    .map(
                      (slide) => Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(slide.name),
                            SizedBox(height: 12),
                            Text(slide.content),
                          ],
                        ),
                      ),
                    )
                    .toList(),
              );
            }),
      ),
    );
  }
}
