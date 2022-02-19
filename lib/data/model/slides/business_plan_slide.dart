import 'package:ppp/data/model/slide.dart';

// TODO: implement BusinessPlanSlide
class BusinessPlanSlide extends Slide {
  BusinessPlanSlide({
    required int id,
    required int briefingId,
    required SlideType type,
    required String name,
  }) : super(id: id, briefingId: briefingId, type: type, name: name);
}
