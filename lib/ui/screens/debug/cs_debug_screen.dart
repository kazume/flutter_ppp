import 'dart:math';

import 'package:flutter/material.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:provider/provider.dart';

class CsDebugScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final repository = Provider.of<Repository>(context);

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text('Debug Me! 🤪'),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Text('A Few Buttons for Demo data...'),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                RaisedButton(
                    onPressed: () async {
                      final briefs = await repository.allBriefings();
                      if (briefs.length > 0) {
                        final briefingId = briefs[
                                Random(DateTime.now().millisecondsSinceEpoch)
                                    .nextInt(briefs.length)]
                            .id;
                        await repository.addTextSlideForBriefing(briefingId);
                        Navigator.pop(context);
                      }
                    },
                    child: Text('text')),
                RaisedButton(onPressed: () {}, child: Text('chart')),
                RaisedButton(onPressed: () {}, child: Text('table')),
              ],
            ),
            Text('some more debug actions...'),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                RaisedButton(
                    onPressed: () => _renameAt2(context),
                    child: Text('repair #3')),
                RaisedButton(onPressed: () {}, child: Text('')),
                RaisedButton(onPressed: () {}, child: Text('')),
              ],
            ),
            Divider(),
            StreamBuilder<List<Slide>>(
              stream: repository.watchAllSlidesForBriefing(3),
              builder: (context, snapshot) {
                if (!snapshot.hasData) return Container();
                return Container(
                  height: 500,
                  child: ReorderableListView(
                    onReorder: (oldPos, newPos) =>
                        repository.moveSlideInBriefing(
                            3, snapshot.data[oldPos].id, oldPos, newPos),
                    children: snapshot.data
                        .map((slide) => ListTile(
                            key: ValueKey(slide.id),
                            title: Text(slide.name),
                            trailing: Text('${slide.sortPosition}')))
                        .toList(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  _renameAt2(BuildContext context) {
    final repo = Provider.of<Repository>(context, listen: false);
    repo.getAllSlidesForBriefing(3).then((slides) {
      print('we have ${slides.length} slides');
      for (final i in List<int>.generate(slides.length, (index) => index)) {
        repo.renameSlide(slides[i].id, 'slide #$i');
        repo.setSlidePosition(slides[i].id, i);
      }
    });
  }
}
