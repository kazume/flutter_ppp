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
      appBar: AppBar(
        actions: <Widget>[
          IconButton(
              icon: Icon(Icons.exposure_plus_1),
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CsDebugScreen2(),
                    ));
              })
        ],
      ),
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
                RaisedButton(
                    onPressed: () async {
                      final briefs = await repository.allBriefings();
                      if (briefs.length > 0) {
                        final briefingId = briefs[
                                Random(DateTime.now().millisecondsSinceEpoch)
                                    .nextInt(briefs.length)]
                            .id;
                        Slide s = await repository
                            .addChartSlideForBriefing(briefingId);

//                        final ySeriesNames = ['Austria'];
//                        final xAxisLabels = [
//                          '2000',
//                          '2005',
//                          '2010',
//                          '2015',
//                          '2020'
//                        ];
//                        final ySeries = [
//                          List<double>.generate(xAxisLabels.length,
//                              (i) => (14.0 * pow(1.7, i)).toDouble()),
//                        ];

//                        await repository.updateSlideData(
//                            s.id,
//                            SlideData.chart(
//                                xAxisLabels, ySeriesNames, ySeries));

                        Navigator.pop(context);
                      }
                    },
                    child: Text('chart')),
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
                    onReorder: (oldPos, newPos) => repository.moveSlide(
                        snapshot.data[oldPos], oldPos, newPos),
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
      }
    });
  }
}

class CsDebugScreen2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('+1 CS Debug'),
      ),
      body: _body(),
    );
  }

  Widget _body() {
//    final textStyle = TextStyle(fontWeight: FontWeight.bold, fontSize: 60.0);
    return Container(
      padding: const EdgeInsets.all(24.0),
//      height: 450.0,
      child: Wrap(
        spacing: 30.0,
        runSpacing: 20.0,
        children: List.generate(8, (index) => _demoBox('Widget #$index')),
      ),
    );
  }

  Widget _demoBox(String text) => SizedBox(
        width: 100,
        height: 100,
        child: Container(
          color: Colors.white70,
          child: Text(
            text,
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 60),
          ),
        ),
      );
}
