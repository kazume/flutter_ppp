import 'package:ppp/data/model/slide.dart';

class BusinessIdeaSlide extends Slide {
  BusinessIdeaSlide({
    required int id,
    required int briefingId,
    required String name,
  }) : super(
          id: id,
          briefingId: briefingId,
          type: SlideType.BusinessIdeaPlan,
          name: name,
        );

  static final topics = [
    'The Problem(s) we are solving',
    'How are people dealing with this problem now?',
    'Outline of our solution',
    'Uniqueness of our solution',
    'Team & organizational structure',
    'Target customers / Market analysis',
    'Customer Acquisition (+channels)',
    'Keys to success (+numbers)',
    'Revenue sources',
    'Financial needs & cost structure (fixed, variable)',
    'Marketing plan',
    'Break even',
  ];

  List<String> get questions =>
      data!.tableRows!.map((r) => r.header).toList(growable: false);

  List<String?> get answers =>
      data!.tableRows!.map((r) => r.content).toList(growable: false);

  void changeAnswerAt(int index, String? newAnswer) =>
      data!.tableRows![index].content = newAnswer;
}
