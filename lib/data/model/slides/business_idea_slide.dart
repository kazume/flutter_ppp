import 'package:ppp/data/model/slide.dart';

// TODO: implement BusinessIdeaSlide
class BusinessIdeaSlide extends Slide {
  BusinessIdeaSlide({
    required int id,
    required int briefingId,
    required SlideType type,
    required String name,
  }) : super(id: id, briefingId: briefingId, type: type, name: name);
}
