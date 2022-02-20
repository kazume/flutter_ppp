import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_archive/flutter_archive.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/checklist_slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/data/model/slides/minimum_viable_product_slide.dart';
import 'package:ppp/data/model/slides/personas_slide.dart';
import 'package:ppp/data/model/slides/swot_analysis_slide.dart';
import 'package:ppp/data/model/slides/timeline_slide.dart';
import 'package:ppp/data/moor_db/database.dart';
import 'package:ppp/data/pdf/pdf_generator.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/screens/cs_pdf_gen.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';

class ChristophClipper extends CustomClipper<Path> {
  final double bottomWidth;

  ChristophClipper(this.bottomWidth);

  @override
  Path getClip(Size size) {
    var path = Path();

    path.lineTo((size.width - bottomWidth) / 2.0, size.height);
    path.lineTo(size.width - (size.width - bottomWidth) / 2.0, size.height);
    path.lineTo(size.width, 0.0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}

class CsDebugScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final repository = Provider.of<Repository>(context);

    //final showMeThePersonaIcons = false;

    return Scaffold(
      appBar: AppBar(
//        actions: <Widget>[
//          IconButton(
//              icon: Icon(Icons.exposure_plus_1),
//              onPressed: () {
//                Navigator.push(
//                    context,
//                    MaterialPageRoute(
//                      builder: (context) => CsDebugScreen1(),
//                    ));
//              }),
//          IconButton(
//              icon: Icon(Icons.exposure_plus_2),
//              onPressed: () {
//                Navigator.push(
//                    context,
//                    MaterialPageRoute(
//                      builder: (context) => CsDebugScreen2(),
//                    ));
//              }),
//        ],
          ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Center(
                child: Text(
                  '🤪 Debug Me! 🤪',
                  textScaleFactor: 2.0,
//                textAlign: TextAlign.center,
                ),
              ),
            ),
//            Padding(
//              padding: const EdgeInsets.symmetric(horizontal: 12.0),
//              child: Text('A Few Buttons for Demo data...'),
//            ),
//            Row(
//              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//              children: <Widget>[
//                RaisedButton(
//                    onPressed: () async {
//                      final briefs = await repository.allBriefings();
//                      if (briefs.length > 0) {
//                        final briefingId = briefs[
//                                Random(DateTime.now().millisecondsSinceEpoch)
//                                    .nextInt(briefs.length)]
//                            .id;
//                        await repository.addSlideForBriefing(
//                            briefingId, SlideType.Text, 'new text slide', null);
//                        Navigator.pop(context);
//                      }
//                    },
//                    child: Text('text')),
//                RaisedButton(
//                    onPressed: () async {
//                      final briefs = await repository.allBriefings();
//                      if (briefs.length > 0) {
//                        final briefingId = briefs[
//                                Random(DateTime.now().millisecondsSinceEpoch)
//                                    .nextInt(briefs.length)]
//                            .id;
//                        Slide s = await repository.addSlideForBriefing(
//                            briefingId, SlideType.Chart, 'new chart slide', '');
//
//                        if (s == null) {
//                          print('couldn\'t create slide');
//                        }
//
////                        final ySeriesNames = ['Austria'];
////                        final xAxisLabels = [
////                          '2000',
////                          '2005',
////                          '2010',
////                          '2015',
////                          '2020'
////                        ];
////                        final ySeries = [
////                          List<double>.generate(xAxisLabels.length,
////                              (i) => (14.0 * pow(1.7, i)).toDouble()),
////                        ];
//
////                        await repository.updateSlideData(
////                            s.id,
////                            SlideData.chart(
////                                xAxisLabels, ySeriesNames, ySeries));
//
//                        Navigator.pop(context);
//                      }
//                    },
//                    child: Text('chart')),
//                RaisedButton(
//                    onPressed: () async {
//                      final briefings = await repository.allBriefings();
//                      if (briefings.isNotEmpty) {
//                        final slide = await repository.addSlideForBriefing(
//                            briefings.first.id,
//                            SlideType.Funnel,
//                            'Fun with -nel',
//                            null);
//                        print('added $slide');
//
//                        if (slide is FunnelSlide) {
//                          slide.addStep('Come to website', 5000);
//                          slide.addStep('Visit product page', 0.5);
//                          slide.addStep('Configure product', 0.25);
//                          slide.addStep('Add to cart', 0.75);
//                          slide.addStep(
//                              'Checkout and successful payment', 0.85);
//
//                          repository.updateSlideDataOf(slide);
//                        }
//                      }
//                    },
//                    child: Text('funnel')),
//              ],
//            ),
//            Text('some more debug actions...'),
//            Row(
//              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//              children: <Widget>[
//                RaisedButton(
//                    onPressed: () => _renameAt2(context),
//                    child: Text('repair #3')),
//                RaisedButton(
//                    onPressed: () => _addChartData(repository),
//                    child: Text('chart w data')),
////                RaisedButton(
////                    onPressed: () => _addImageSlide(repository),
////                    child: Text('imgs')),
//              ],
//            ),
//            Divider(),
//            Row(
//              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//              children: <Widget>[
//                OutlineButton(
//                    onPressed: () => _makeDonut(repository),
//                    child: Text('Replace slides in 1st Briefing with 1 donut')),
////                OutlineButton(
////                  onPressed: () => _tryCloud(),
////                  child: Text('cloud...'),
////                ),
//              ],
//            ),
            Divider(),
            // Text('Dropbox'),
            // Wrap(
            //   spacing: 2.0,
            //   children: <Widget>[
            //     OutlineButton(onPressed: _dbInit, child: Text('Init')),
            //     OutlineButton(onPressed: _dbConnect, child: Text('Connect')),
            //     OutlineButton(
            //         onPressed: () => _dbUpload(repository),
            //         child: Text('Upload')),
            //     OutlineButton(onPressed: _dbDownload, child: Text('Download')),
            //   ],
            // ),
            // Divider(),
            Row(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: MaterialButton(
                    elevation: 8.0,
                    color: ColorPalette.cheatSheet5,
                    onPressed: () {},
                    child: Text('mail backup',
                        style: TextStyle(color: Colors.white)),
                  ),
                ),
                Flexible(
                  child: Text(
                    'this should open your default email app to send a zip file containing the repo\'s data',
                    maxLines: 3,
                  ),
                ),
              ],
            ),
            Divider(),
            Row(
              children: <Widget>[
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: MaterialButton(
                    onPressed: () async {
                      final briefings = await repository.allBriefings();
                      if (briefings.isNotEmpty) {
                        final slide = await repository.addSlideForBriefing(
                            briefings.first.id,
                            SlideType.Checklist,
                            'Che(e)cky List',
                            null);
                        print('added $slide');
                        if (slide is ChecklistSlide) {
                          slide.add('Do some thinking');
                          slide.add('Change your mind');
                          slide.toggleCheckedAt(1);
                          slide.add('Change mind - again');
                          slide.add('Think some more');
                          slide.add('Come to a conclusion');
                          repository.updateSlideDataOf(slide);
                        }
                      }
                      Navigator.pop(context);
                    },
                    color: ColorPalette.cheatSheet7,
                    child: Text('Checklist'),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: MaterialButton(
                    onPressed: () async {
                      final briefings = await repository.allBriefings();
                      if (briefings.isNotEmpty) {
                        final slide = await repository.addSlideForBriefing(
                            briefings.first.id,
                            SlideType.Personas,
                            'who is who',
                            null);
                        print('added $slide');
                        if (slide is PersonasSlide) {
                          slide.addPersona(
                            Persona.withNewId(1, 'Ivan the Ignorant',
                                'He never listens to anyone. Doesn\'t take advice. Thinks he knows everything he needs, and does not need anything else.'),
                          );
                          slide.addPersona(
                            Persona.withNewId(2, 'Beate the Bitch',
                                'Her name says it all....'),
                          );
                          slide.addPersona(
                            Persona.withNewId(6, 'Simon the Silent', '🤐'),
                          );
                          repository.updateSlideDataOf(slide);
                        }
                      }
                      Navigator.pop(context);
                    },
                    color: ColorPalette.cheatSheet7,
                    child: Text('Personas'),
                  ),
                ),
              ],
            ),
            Divider(),
            // if (showMeThePersonaIcons)
            //   Wrap(
            //     children: allPersonas
            //         .map((p) => Padding(
            //               padding: const EdgeInsets.all(8.0),
            //               child: Icon(
            //                 p,
            //                 size: 20.0,
            //                 color: ColorPalette.primaryTextColor,
            //               ),
            //             ))
            //         .toList(),
            //   ),
            //if (showMeThePersonaIcons) Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Wrap(
                spacing: 16.0,
                children: [
                  MaterialButton(
                    color: ColorPalette.cheatSheet7,
                    onPressed: () async {
                      final briefings = await repository.allBriefings();
                      if (briefings.isNotEmpty) {
                        final briefing = briefings.first;
                        final s = await repository.addSlideForBriefing(
                            briefing.id, SlideType.Timeline, 'A Time Line');
                        if (s is TimelineSlide) {
                          s.add('FEB 2020', 'First Meetup @ Egon\'s place');
                          s.add('AUG 2020',
                              'EZ and CS are sweating while coding, while OO is on vacation...');

                          repository.updateSlideDataOf(s);

                          s.add('MAR 2020', 'WTF did just happen??????????');
                          s.move(from: 2, to: 1);

                          repository.updateSlideDataOf(s);
                        }
                        Navigator.pop(context);
                      }
                      print('why so serious?');
                    },
                    child: Text('Timeline'),
                  ),
                  MaterialButton(
                    color: ColorPalette.cheatSheet7,
                    onPressed: () async {
                      final briefings = await repository.allBriefings();
                      if (briefings.isNotEmpty) {
                        final briefing = briefings.first;
                        final s = await repository.addSlideForBriefing(
                            briefing.id,
                            SlideType.MinimumViableProduct,
                            '(1) MVP');
                        if (s is MinimumViableProductSlide) {
                          s.add('Cloud Saving', true);
                          s.add('Dark mode', false);
                          s.add('Screen Keep alive', false);
                          s.add('Mail Backup', true);

                          repository.updateSlideDataOf(s);
                        }
                        Navigator.pop(context);
                      }
                      print('why so serious?');
                    },
                    child: Text('M.V.P.'),
                  ),
                  MaterialButton(
                    color: ColorPalette.cheatSheet7,
                    onPressed: () async {
                      final briefings = await repository.allBriefings();
                      if (briefings.isNotEmpty) {
                        final briefing = briefings.first;
                        final s = await repository.addSlideForBriefing(
                            briefing.id,
                            SlideType.SwotAnalysis,
                            'S(o)W(h)OT ?');
                        if (s is SwotAnalysisSlide) {
                          s.strengths = 'Unique Features\n\nEasy to understand';
                          s.weaknesses = 'none :~>';
                          s.opportunities = 'same as weaknesses';
                          s.threats = 'this is a potential time-burner';

                          repository.updateSlideDataOf(s);
                        }
                        Navigator.pop(context);
                      }
                      print('why so serious?');
                    },
                    child: Text('SWOT'),
                  ),
                  Divider(),
                  MaterialButton(
                    color: ColorPalette.cheatSheet7,
                    onPressed: () async {
                      final briefings = await repository.allBriefings();
                      if (briefings.isNotEmpty) {
                        final briefing = briefings.first;
                        final s = await repository.addSlideForBriefing(
                            briefing.id, SlideType.Images, 'Images');
                        if (s is ImagesSlide) {
                          repository.updateSlideDataOf(s);
                        }
                        Navigator.pop(context);
                      }
                      print('i can only IMAGinE');
                    },
                    child: Text('Image'),
                  ),
                  MaterialButton(
                    color: ColorPalette.cheatSheet7,
                    onPressed: () async {
                      final briefings = await repository.allBriefings();
                      if (briefings.isNotEmpty) {
                        final briefing = briefings.first;
                        final s = await repository.addSlideForBriefing(
                            briefing.id, SlideType.Journey, 'Customer Journey');
                        print('i made a thing!');
                      }
                    },
                    child: Text('Journey'),
                  ),
                  Divider(),
                  Row(
                    children: [
                      MaterialButton(
                        color: ColorPalette.cheatSheet2,
                        onPressed: () async {
                          print('Create PDF');

                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => CsPdfGen()),
                          );
                        },
                        child: Text(
                          'Create PDF',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      SizedBox(width: 24),
                      MaterialButton(
                        onPressed: () async {
                          final pdfGen = PdfGenerator();

                          // final briefings = await repository.allBriefings();
                          // final briefingId = briefings.last.id;
                          // await pdfGen.printBriefing(
                          //   id: briefingId,
                          //   repository: repository,
                          // );

                          pdfGen.generateTestPage();

                          final dir = await getApplicationDocumentsDirectory();
                          final docFileName = '${dir.path}/testOutput.pdf';
                          pdfGen.save(docFileName);
                          // print('doc written\n$docFileName');
                        },
                        color: ColorPalette.cheatSheet2,
                        child: Text('PDF styled...'),
                      )
                    ],
                  ),
                ],
              ),
            ),
            //_testReorderingUsing(repository),
          ],
        ),
      ),
    );
  }

//   void _dbConnect() {
//     print('DropboxConnect');
//     Dropbox.testLogin();
//   }
//
//   void _dbDownload() {
//     print('DropboxDownload');
//     Dropbox.testDownload();
//   }
//
//   void _dbInit() {
//     print('DropboxInit');
//     Dropbox.initDropbox();
//   }
//
//   void _dbUpload(Repository repository) async {
//     print('DropboxUpload');
//
//     final fileToUpload = await _generateFile(repository);
//
//     final uploadResult = await Dropbox.testUpload(fileToUpload?.path);
//     print('uploadResult = $uploadResult');
//
// //    final tempPath = await getTemporaryDirectory();
// //    final tempFilename = '${tempPath.path}/myTempFile.txt';
// //    final tempFile = File(tempFilename);
// //    tempFile.writeAsStringSync('hello on the other side!');
// //    tempFile.writeAsStringSync('something else', mode: FileMode.append);
// //    final result = await Dropbox.testUpload(tempFile.path);
// //    print('testUpload result = $result');
// //
// //    final docPath = await getApplicationDocumentsDirectory();
// //    final databaseFilename = '${docPath.path}/ppp.db';
// //    //print('is DB at $databaseFilename ?');
// //    final dbUploadResult = await Dropbox.testUpload(databaseFilename);
// //    print('dbUpload resulst = $dbUploadResult');
//   }

  // ignore: unused_element
  Future<File?> _generateFile(Repository repository) async {
    final allBriefings = await repository.allBriefings();
    if (allBriefings.isNotEmpty) {
      final allSlides =
          await repository.getAllSlidesForBriefing(allBriefings.first.id);

      final json = jsonEncode(allSlides);

//      for (final slide in allSlides) {
//        final json = jsonEncode(slide);
      print(json);
//      }

      final briefingId = allBriefings.first.id;
      final briefingName = allBriefings.first.name;

      final documentsDir = await getApplicationDocumentsDirectory();
      final briefingDir = Directory('${documentsDir.path}/$briefingId');
      final slidesFile = File('${briefingDir.path}/slides.json');
      slidesFile.writeAsStringSync(json);

      final tempPath = await getTemporaryDirectory();

      final zipFile = File('${tempPath.path}/$briefingName.ppp');
      if (await zipFile.exists()) {
        await zipFile.delete();
      }
      try {
        await ZipFile.createFromDirectory(
            sourceDir: briefingDir, zipFile: zipFile);
        return zipFile;
      } catch (e) {
        print(e);
      }
    }

    return null;
  }

  // void _mailBackup(Repository repository) async {
  //   print('Mail Backup...');
  //   final briefingName = (await repository.allBriefings()).first.name;
  //   final backupFile = await _generateFile(repository);
  //   final mailOptions = MailOptions(
  //     subject: 'Your Backup of "$briefingName"',
  //     body:
  //         'Please find enclosed a backup file containing your work on $briefingName.',
  //     attachments: [backupFile.path],
  //   );
  //   await FlutterMailer.send(mailOptions);
  // }

//  Widget _testReorderingUsing(Repository repository) =>
//      StreamBuilder<List<Slide>>(
//        initialData: [],
//        stream: repository.watchAllSlidesForBriefing(1),
//        builder: (context, snapshot) {
//          if (!snapshot.hasData) {
//            print('no data');
//            return Container(
//              child: Text('no data'),
//            );
//          }
//          print(snapshot);
//          repository
//              .allBriefings()
//              .then((value) => value.first.id)
//              .then((value) => print('id = $value'));
//          return Container(
//            height: 300,
//            child: ReorderableListView(
//              onReorder: (oldPos, newPos) =>
//                  repository.moveSlide(snapshot.data[oldPos], oldPos, newPos),
//              children: snapshot.data
//                  .map((slide) => ListTile(
//                      key: ValueKey(slide.id),
//                      title: Text(slide.name),
//                      trailing: Text('${slide.sortPosition}')))
//                  .toList(),
//            ),
//          );
//        },
//      );

//  _tryCloud() async {
//    print('_tryCloud()');
//
////    final token = await Dropbox.getAccessToken();
////    print('token = $token');
////    if (token == null) {
////      await Dropbox.authorize();
////      print('authorized?');
////    }
////    final user = await Dropbox.getAccountName();
////    print('user = $user');
//
////    final tempDir = await getTemporaryDirectory();
////    var filepath = '${tempDir.path}/test_download.png'; // for iOS only!!
////    print(filepath);
////
////    final result = await Dropbox.download('/screenshot.png', filepath,
////        (downloaded, total) {
////      print('progress $downloaded / $total');
////    });
////
////    print(result);
////    print(File(filepath).statSync());
//
////    final List<dynamic> list = await Dropbox.listFolder('');
////    for (final item in list) {
////      print('item = $item');
////      print('type = ${item.runtimeType}');
////      print('filename = ${item['name']}');
////    }
//  }

//  _makeDonut(Repository repo) async {
//    final briefings = await repo.allBriefings();
//    if (briefings.isEmpty) return;
//    final briefing = briefings.first;
//    for (Slide slide in await repo.getAllSlidesForBriefing(briefing.id)) {
//      repo.deleteSlide(slide);
//    }
//    final slide = await repo.addSlideForBriefing(
//        briefing.id,
//        SlideType.Donut,
//        'DoNut',
//        'Flights in EUROCONTROL airspace.\n\nThis is the total number of flights as seen by eurocontrol.int on July 16th. Mind you, this is after the full grounding/shutdown of quite a few carriers.\n\nIt will be years until this recovers to 2019 levels.');
//    if (slide is DonutSlide) {
//      while (slide.numberOfSlices > 0) {
//        slide.deleteSliceAt(index: 0);
//      }
//
//      slide.addSlice(name: 'Air France or whatever it is called', value: 374);
//      slide.addSlice(name: 'Easyjet', value: 374);
//      slide.addSlice(name: 'Lufthansa', value: 411);
//      slide.addSlice(name: 'Ryanair', value: 855);
//      slide.addSlice(name: 'SAS', value: 306);
//      slide.addSlice(name: 'Turkish', value: 613);
//      slide.addSlice(name: 'Vueling', value: 270);
//      slide.addSlice(name: 'Wideroe', value: 294);
//      slide.addSlice(name: 'Wizz Air', value: 448);
//      slide.addSlice(name: 'others', value: 2293.747);
////      slide.addSlice(name: 'Pegasus', value: 251);
////      slide.addSlice(name: 'others', value: 2043);
//
////      print('add sleep...');
////      slide.addSlice(name: 'sleep', value: 6.5);
////      slide.deleteSliceAt(index: 1);
////      slide.addSlice(name: 'be serious', value: 0.3);
////      slide.renameSliceAt(index: 0, to: '\'at\' work');
////      slide.changeValueAt(index: 0, to: slide.slices[0].value * 0.8);
//      final success = await repo.updateSlideDataOf(slide);
//      print('succes ? $success');
//    }
//  }
//
//  _addChartData(Repository repository) async {
//    final briefings = await repository.allBriefings();
//    if (briefings.isNotEmpty) {
//      final briefing = briefings.first;
//      final slides = await repository.getAllSlidesForBriefing(briefing.id);
//      for (var slide in slides) {
//        print('slide: $slide');
//        if (slide.type == SlideType.Chart) {
//          final chartSlide = slide as ChartSlide;
//
//          while (chartSlide.numberOfSeries > 0) {
//            chartSlide.removeSeriesAt(0);
//          }
//          while (chartSlide.numberOfXLabels > 0) {
//            chartSlide.removeXAt(0);
//          }
//          print('removed all data');
//
//          chartSlide.addSeries('productivity');
//          ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su']
//              .forEach((e) => chartSlide.addX(e));
//          chartSlide.setValue(seriesIndex: 0, xIndex: 0, value: 2.1);
//          chartSlide.setValue(seriesIndex: 0, xIndex: 1, value: 10.2);
//          chartSlide.setValue(seriesIndex: 0, xIndex: 2, value: 6.3);
//          chartSlide.setValue(seriesIndex: 0, xIndex: 3, value: 22.4);
//          chartSlide.setValue(seriesIndex: 0, xIndex: 4, value: 8.5);
//          chartSlide.setValue(seriesIndex: 0, xIndex: 5, value: 2.6);
//          chartSlide.setValue(seriesIndex: 0, xIndex: 6, value: 1.7);
//
//          repository.updateSlideDataOf(chartSlide);
//          return;
//        }
//      }
//    }
//  }
//
////  _addImageSlide(Repository repository) async {
////    final briefings = await repository.allBriefings();
////    if (briefings.isNotEmpty) {
////      final briefing = briefings.first;
////      final slides = await repository.getAllSlidesForBriefing(briefing.id);
////      bool foundImage =
////          slides.any((element) => element.type == SlideType.Images);
//////      print('have image slide? $foundImage');
////      if (!foundImage) {
////        final slide = await repository.addSlideForBriefing(
////            briefing.id, SlideType.Images, 'new images slide', '');
////        print('new slide has id ${slide.id}');
////      }
////      for (Slide slide in slides) {
//////        print('slide id ${slide.id} has type ${slide.type}');
//////        print(slide);
////        if (slide is ImagesSlide) {
////          final list = slide.images;
////          print('we have ${list.length} images here.');
////          if (list.isEmpty) {
////            final imagePicker = ImagePicker();
////            final pickedFile =
////                await imagePicker.getImage(source: ImageSource.gallery);
////            print('pickedFile = $pickedFile');
////            if (pickedFile != null) {
////              slide.addImage(
////                  image: File(pickedFile.path), description: 'some image');
////              repository.updateSlideDataOf(slide);
////            }
////          } else {
////            for (ImageWithDescription iwd in list) {
////              print(iwd);
////            }
////          }
////        }
////      }
////    }
////  }
//
//  _renameAt2(BuildContext context) {
//    final repo = Provider.of<Repository>(context, listen: false);
//    repo.getAllSlidesForBriefing(3).then((slides) {
//      print('we have ${slides.length} slides');
//      for (final i in List<int>.generate(slides.length, (index) => index)) {
//        repo.renameSlide(slides[i], 'slide #$i');
//      }
//    });
//  }
}

class CsDebugScreen1 extends StatelessWidget {
  final bool makeFunnel;

  CsDebugScreen1({this.makeFunnel = true});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('+1 CS Debug'),
      ),
      body: makeFunnel ? _myFunnel(context) : _body(context),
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

  Widget _myFunnel(BuildContext context) {
    final funnelBars = <Widget>[
      Container(
        alignment: Alignment.center,
        color: ColorPalette.cheatSheet1,
        height: 80.0,
        width: double.infinity,
        child: Text(
          'one',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text('5.000'),
      ),
      Container(
        alignment: Alignment.center,
        color: ColorPalette.cheatSheet2,
        height: 80.0,
        width: double.infinity,
        child: Text(
          'two',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text('5.000'),
      ),
      Container(
        alignment: Alignment.center,
        color: ColorPalette.cheatSheet3,
        height: 80.0,
        width: double.infinity,
        child: Text(
          'three',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text('5.000'),
      ),
      Container(
        alignment: Alignment.center,
        color: ColorPalette.cheatSheet4,
        height: 80.0,
        width: double.infinity,
        child: Text(
          'four',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text('5.000'),
      ),
      Container(
        alignment: Alignment.center,
        color: ColorPalette.cheatSheet5,
        height: 80.0,
        width: double.infinity,
        child: Text(
          'five',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text('5.000'),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ClipPath(
        clipper: ChristophClipper(120.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: funnelBars.take(2 * 4).toList(),
        ),
      ),
    );
  }
}

class CsDebugScreen2 extends StatefulWidget {
  final uuid = Uuid();
  final briefingId = 1;
  final slideId = 12;

  @override
  _CsDebugScreen2State createState() => _CsDebugScreen2State();
}

class SfChartData {
  final String x;
  final double y;
  final Color? color;

  SfChartData(this.x, this.y, [this.color]);
}

class _CsDebugScreen2State extends State<CsDebugScreen2> {
  File? _image;

//  Directory _thisTempDirectory;
  final imagePicker = ImagePicker();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('+2 CS Debug'),
        actions: <Widget>[
//          IconButton(
//              icon: Icon(Icons.list),
//              onPressed: () async {
//                if (_thisTempDirectory != null) {
//                  final files = _thisTempDirectory.listSync();
//                  for (final file in files) {
//                    final filename =
//                        file.path.substring(1 + file.path.lastIndexOf('/'));
//                    print('found $filename');
//                  }
//                } else {
//                  print('dont know where to look');
//                }
//              }),
//          IconButton(
//              icon: Icon(Icons.delete_forever),
//              onPressed: () async {
//                if (_thisTempDirectory != null) {
//                  final files = _thisTempDirectory.listSync();
//                  for (final file in files) {
//                    if (!FileSystemEntity.isDirectorySync(file.path)) {
//                      file.deleteSync();
//                    }
//                  }
//                }
//              }),
          IconButton(
              icon: Icon(Icons.delete_sweep),
              onPressed: () async {
                final repo = Provider.of<Repository>(context, listen: false);
                final slide = await repo.getSlideWithId(12);
                if (slide is ImagesSlide) {
                  var count = slide.images.length;
                  while (count-- > 0) {
                    slide.removeImageAt(0);
                  }
                  repo.updateSlideDataOf(slide);
                }

                final documentsDir = await getApplicationDocumentsDirectory();
                final briefingDir =
                    Directory('${documentsDir.path}/${widget.briefingId}');
                briefingDir
                    .delete(recursive: true)
                    .then((value) => Directory(value.path).createSync());
              }),
        ],
      ),
      body: Column(
        children: <Widget>[
          Text('test to add/import an image from somewhere'),
          Divider(),
          ElevatedButton(
            onPressed: () async {
              await getImage();
//              if (_image != null) {
//                final tempPath = _image.absolute.parent;
//                for (final item in tempPath.listSync()) {
//                  print('${item.path.substring(item.path.lastIndexOf('/'))}');
//                }
//                final tempDir = await getTemporaryDirectory();
//                print(tempDir.absolute.path);
//                print('${_image.absolute.path}');
//              }
              //print('pressed.');
            },
            child: Text('add Image'),
          ),
          SizedBox(height: 8, child: Container(color: Colors.grey)),
          FutureBuilder<List<FileSystemEntity>>(
            future: getApplicationDocumentsDirectory().then((value) =>
                Directory('${value.path}/${widget.briefingId}/')
                    .list()
                    .toList()),
//            future: getTemporaryDirectory().then((dir) => dir.list().toList()),
            builder: (context, snapshot) {
              //print('building...');
              if (!snapshot.hasData)
                return Center(child: Text('to be implemented'));
              //print('there is some data.');
              final imageFiles = snapshot.data!
                  .where((element) => element.path.endsWith('png'))
                  .toList();
              //print('should be ${imageFiles.length} files');
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Wrap(
                  spacing: 20.0,
//                  runSpacing: 20.0,
                  children: imageFiles
                      .map((e) => Image.file(
                            e as File,
                            height: 100.0,
                            width: 100.0,
                            //fit: BoxFit.cover,
                          ))
                      .toList(),
                ),
              );
            },
          ),
//          SizedBox(height: 8, child: Container(color: Colors.grey)),
//          Expanded(
//              child: (_image == null)
//                  ? Text('no image selected')
//                  : Padding(
//                      padding: const EdgeInsets.all(8.0),
//                      child: Image.file(_image))),
        ],
      ),
    );
  }

  Future getImage() async {
//    final repo = Provider.of<Repository>(context);
//    final Slide slide = await repo.getSlideWithId(widget.slideId);

    final pickedFile = await imagePicker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final documentsDir = await getApplicationDocumentsDirectory();
      final uuid = widget.uuid.v4();
      final ending =
//          pickedFile.path.substring(1 + pickedFile.path.lastIndexOf('.'));
          'png';
      final filename = '$uuid.$ending';

      final newPath =
          p.join(documentsDir.path, widget.briefingId.toString(), filename);

      final briefingDir =
          Directory(p.join(documentsDir.path, widget.briefingId.toString()));
      if (!await briefingDir.exists()) {
        print('need to create the dir...');
        await briefingDir.create(recursive: true);
        print('done.');
      } else {
        print('the directory ${briefingDir.path} exists.');
      }

      final picked = File(pickedFile.path);
//      _thisTempDirectory = picked.parent;

      final image = img.decodeImage(await picked.readAsBytes())!;
      print('image is of size ${image.width} x ${image.height}');

      final resizedImage = (image.width > image.height)
          ? img.copyResize(
              image,
              height: 300,
            )
          : img.copyResize(
              image,
              width: 300,
            );

      _image = await File(newPath).writeAsBytes(img.encodePng(resizedImage));

//      _image = await picked.copy(newPath);
      picked.delete();

      print(_image);

      final repo = Provider.of<Repository>(context, listen: false);
      final slide = await repo.getSlideWithId(12);
      if (slide is ImagesSlide) {
        print('we got an images slide');
        final fileName = _image!.path;
        final random =
            fileName.substring(fileName.length - 8, fileName.length - 4);
        slide.addImage(
            image: filename, description: 'This is just an Image $random');
        repo.updateSlideDataOf(slide);
        print(slide);
      }
    }

    setState(() {
      _image = (pickedFile != null) ? File(pickedFile.path) : null;
    });
  }
}
