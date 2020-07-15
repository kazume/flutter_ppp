import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/ui/widgets/slides/slide_widget_factory.dart';

class ImagesSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    // TODO: implement buildEditWidget
    throw UnimplementedError();
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    throw UnimplementedError();
  }

  @override
  Widget buildSummaryWidget(BuildContext context) {
    return SummaryWidget(
      title: I18n.of(context).images,
      iconData: PppIcons.add_slide_image,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    return ImagesSlideWidget(slide: slide);
  }
}

class ImagesSlideWidget extends StatelessWidget {
  final ImagesSlide imagesSlide;

  ImagesSlideWidget({@required Slide slide})
      : imagesSlide = slide as ImagesSlide;

  @override
  Widget build(BuildContext context) {
    if (imagesSlide.images.isEmpty) {
      return Center(child: Text('no images'));
    }
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(children: <Widget>[
        Text(imagesSlide.images.first.description),
        Flexible(child: Image.file(imagesSlide.images.first.imageFile)),
      ]),
    );
  }
}
