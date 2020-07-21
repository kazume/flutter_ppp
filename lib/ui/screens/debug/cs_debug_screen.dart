import 'dart:io';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/chart_slide.dart';
import 'package:ppp/data/model/slides/donut_slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/widgets/slides/slide_widget_factory.dart';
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
                      builder: (context) => CsDebugScreen1(),
                    ));
              }),
          IconButton(
              icon: Icon(Icons.exposure_plus_2),
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CsDebugScreen2(),
                    ));
              }),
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
                        await repository.addSlideForBriefing(
                            briefingId, SlideType.Text, 'new text slide', null);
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
                        Slide s = await repository.addSlideForBriefing(
                            briefingId, SlideType.Chart, 'new chart slide', '');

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
                RaisedButton(
                    onPressed: () => _addChartData(repository),
                    child: Text('chart w data')),
                RaisedButton(
                    onPressed: () => _addImageSlide(repository),
                    child: Text('imgs')),
              ],
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                OutlineButton(
                    onPressed: () => _makeDonut(repository),
                    child: Text('donut')),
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

  _makeDonut(Repository repo) async {
    final briefings = await repo.allBriefings();
    if (briefings.isEmpty) return;
    final briefing = briefings.first;
    for (Slide slide in await repo.getAllSlidesForBriefing(briefing.id)) {
      repo.deleteSlide(slide);
    }
    final slide = await repo.addSlideForBriefing(
        briefing.id,
        SlideType.Donut,
        'DoNut',
        'Flights in EUROCONTROL airspace.\n\nThis is the total number of flights as seen by eurocontrol.int on July 16th. Mind you, this is after the full grounding/shutdown of quite a few carriers.\n\nIt will be years until this recovers to 2019 levels.');
    if (slide is DonutSlide) {
      while (slide.numberOfSlices > 0) {
        slide.deleteSliceAt(index: 0);
      }

      slide.addSlice(name: 'Air France or whatever it is called', value: 374);
      slide.addSlice(name: 'Easyjet', value: 374);
      slide.addSlice(name: 'Lufthansa', value: 411);
      slide.addSlice(name: 'Ryanair', value: 855);
      slide.addSlice(name: 'SAS', value: 306);
      slide.addSlice(name: 'Turkish', value: 613);
      slide.addSlice(name: 'Vueling', value: 270);
      slide.addSlice(name: 'Wideroe', value: 294);
      slide.addSlice(name: 'Wizz Air', value: 448);
      slide.addSlice(name: 'others', value: 2293.747);
//      slide.addSlice(name: 'Pegasus', value: 251);
//      slide.addSlice(name: 'others', value: 2043);

//      print('add sleep...');
//      slide.addSlice(name: 'sleep', value: 6.5);
//      slide.deleteSliceAt(index: 1);
//      slide.addSlice(name: 'be serious', value: 0.3);
//      slide.renameSliceAt(index: 0, to: '\'at\' work');
//      slide.changeValueAt(index: 0, to: slide.slices[0].value * 0.8);
      final success = await repo.updateSlideDataOf(slide);
      print('succes ? $success');
    }
  }

  _addChartData(Repository repository) async {
    final briefings = await repository.allBriefings();
    if (briefings.isNotEmpty) {
      final briefing = briefings.first;
      final slides = await repository.getAllSlidesForBriefing(briefing.id);
      for (var slide in slides) {
        print('slide: $slide');
        if (slide.type == SlideType.Chart) {
          final chartSlide = slide as ChartSlide;

          while (chartSlide.numberOfSeries > 0) {
            chartSlide.removeSeriesAt(0);
          }
          while (chartSlide.numberOfXLabels > 0) {
            chartSlide.removeXAt(0);
          }
          print('removed all data');

          chartSlide.addSeries('productivity');
          ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su']
              .forEach((e) => chartSlide.addX(e));
          chartSlide.setValue(seriesIndex: 0, xIndex: 0, value: 2.1);
          chartSlide.setValue(seriesIndex: 0, xIndex: 1, value: 10.2);
          chartSlide.setValue(seriesIndex: 0, xIndex: 2, value: 6.3);
          chartSlide.setValue(seriesIndex: 0, xIndex: 3, value: 22.4);
          chartSlide.setValue(seriesIndex: 0, xIndex: 4, value: 8.5);
          chartSlide.setValue(seriesIndex: 0, xIndex: 5, value: 2.6);
          chartSlide.setValue(seriesIndex: 0, xIndex: 6, value: 1.7);

          repository.updateSlideDataOf(chartSlide);
          return;
        }
      }
    }
  }

  _addImageSlide(Repository repository) async {
    final briefings = await repository.allBriefings();
    if (briefings.isNotEmpty) {
      final briefing = briefings.first;
      final slides = await repository.getAllSlidesForBriefing(briefing.id);
      bool foundImage =
          slides.any((element) => element.type == SlideType.Images);
//      print('have image slide? $foundImage');
      if (!foundImage) {
        final slide = await repository.addSlideForBriefing(
            briefing.id, SlideType.Images, 'new images slide', '');
//        print('new slide has id ${slide.id}');
      }
      for (Slide slide in slides) {
//        print('slide id ${slide.id} has type ${slide.type}');
//        print(slide);
        if (slide is ImagesSlide) {
          final list = slide.images;
          print('we have ${list.length} images here.');
          if (list.isEmpty) {
            final imagePicker = ImagePicker();
            final pickedFile =
                await imagePicker.getImage(source: ImageSource.gallery);
            print('pickedFile = $pickedFile');
            if (pickedFile != null) {
              slide.addImage(
                  image: File(pickedFile.path), description: 'some image');
              repository.updateSlideDataOf(slide);
            }
          } else {
            for (ImageWithDescription iwd in list) {
              print(iwd);
            }
          }
        }
      }
    }
  }

  _renameAt2(BuildContext context) {
    final repo = Provider.of<Repository>(context, listen: false);
    repo.getAllSlidesForBriefing(3).then((slides) {
      print('we have ${slides.length} slides');
      for (final i in List<int>.generate(slides.length, (index) => index)) {
        repo.renameSlide(slides[i], 'slide #$i');
      }
    });
  }
}

class CsDebugScreen1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('+1 CS Debug'),
      ),
      body: _body(context),
    );
  }

  Widget _body(BuildContext context) {
    bool isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
//    final textStyle = TextStyle(fontWeight: FontWeight.bold, fontSize: 60.0);
    return Container(
        padding: const EdgeInsets.all(12.0),
//      height: 450.0,
        child: GridView.count(
          crossAxisSpacing: 12.0,
          mainAxisSpacing: 12.0,
          crossAxisCount: isPortrait ? 3 : 5,
          children: SlideType.values
              .map((e) => _demoBox(
                  '${e.toString().substring(e.toString().indexOf('.') + 1)}'))
              .toList(),
          //List.generate(7, (index) => _demoBox('Widget #$index')),
        ));
  }

  Widget _demoBox(String text) => SizedBox(
        width: 100,
        height: 100,
        child: Container(
          color: Colors.orange[100],
          child: FittedBox(
            child: Text(
              text,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
        ),
      );
}

class CsDebugScreen2 extends StatefulWidget {
  @override
  _CsDebugScreen2State createState() => _CsDebugScreen2State();
}

class _CsDebugScreen2State extends State<CsDebugScreen2> {
  File _image;
  final imagePicker = ImagePicker();

  Future getImage() async {
    final pickedFile = await imagePicker.getImage(source: ImageSource.gallery);

    setState(() {
      _image = (pickedFile != null) ? File(pickedFile.path) : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('+2 CS Debug'),
      ),
      body: Column(
        children: <Widget>[
          Text('test to add/import an image from somewhere'),
          Divider(),
          RaisedButton(
            onPressed: () async {
              await getImage();
              if (_image != null) {
                final tempPath = _image.absolute.parent;
                for (final item in tempPath.listSync()) {
                  print('${item.path.substring(item.path.lastIndexOf('/'))}');
                }
                final tempDir = await getTemporaryDirectory();
                print(tempDir.absolute.path);
                print('${_image.absolute.path}');
              }
              print('pressed.');
            },
            child: Text('add Image'),
          ),
          SizedBox(height: 16),
          Expanded(
              child: (_image == null)
                  ? Text('no image selected')
                  : Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Image.file(_image))),
        ],
      ),
    );
  }
}
