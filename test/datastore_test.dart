// import 'package:flutter_test/flutter_test.dart';
// import 'package:ppp/data/moor_db/moor_data_store.dart';
// import 'package:ppp/data/model/slide.dart';
// import 'package:ppp/data/repository.dart';

void main() {
  // test('briefings methods', () async {
  //   final dataStore = MoorDataStore.inMemory(logSql: true);
  //   final repository = Repository(dataStore: dataStore);
  //
  //   final brief1 = repository.createBriefing('People');
  //   final slide1 = await repository.addSlideForBriefing(
  //       (await brief1).id, SlideType.Text, '', '');
  //   print('slide1.content = ${slide1.content}');
  //   final slidesId = slide1.id;
  //   final brief2 = repository.createBriefing('Propose');
  //   final brief3 = repository.createBriefing('Problems');
  //   await Future.wait([brief1, brief2, brief3]);
  //
  //   print('#######################');
  //
  //   final listOfAllBriefings = await repository.watchAllBriefings().first;
  //   expect(listOfAllBriefings.length, 3);
  //   for (final b in listOfAllBriefings) {
  //     print('${b.id}, ${b.name}, ${b.numberOfSlides}');
  //   }
  //
  //   print('slidesId = $slidesId');
  // });
}
