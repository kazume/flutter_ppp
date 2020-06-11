import 'package:flutter_test/flutter_test.dart';
import 'package:ppp/data/data_store.dart';
import 'package:ppp/data/repository.dart';

void main() {
  test('inMem usable', () async {
    final dataStore = DataStore.inMemory();
    final repository = Repository(dataStore: dataStore);

    assert(repository != null);

    int id = await dataStore.insertBriefingsDummy();
    print('inserted Briefing #$id');

    final firstResult = await dataStore.watchAllBriefings().first;
    for (var b in firstResult) {
      print('>> $b');
    }
  });

  test('briefings methods', () async {
    final dataStore = DataStore.inMemory(logSql: true);
    final repository = Repository(dataStore: dataStore);

    final brief1 = repository.createBriefing('People');
    final slide1 = await repository.addTextSlideForBriefing((await brief1).id);
    print('slide1.content = ${slide1.content}');
    final slidesId = slide1.id;
    final brief2 = repository.createBriefing('Propose');
    final brief3 = repository.createBriefing('Problems');
    await Future.wait([brief1, brief2, brief3]);

    print('#######################');

    final listOfAllBriefings = await repository.watchAllBriefings().first;
    expect(listOfAllBriefings.length, 3);
    for (final b in listOfAllBriefings) {
      print('${b.id}, ${b.name}, ${b.numberOfSlides}');
    }

    print('slidesId = $slidesId');
  });
}
