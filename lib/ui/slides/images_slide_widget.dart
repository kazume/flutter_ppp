import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';

class ImagesSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    // TODO: implement buildEditWidget
    return ErrorContainer('EditWidget for ImagesSlide not yet implemented');
  }

  @override
  Widget buildInfoWidget(BuildContext context) {
    // TODO: implement buildInfoWidget
    return ErrorContainer('InfoWidget for ImagesSlide not yet implemented');
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback onTap) {
    return SummaryWidget(
      title: I18n.of(context).images,
      iconData: PppIcons.add_slide_image,
      onTap: onTap,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is ImagesSlide) return ImagesSlideWidget(slide);
    return ErrorContainer('Slide is not of type ImagesSlide');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context).defaultImagesSlideName;
  }
}

class ImagesSlideWidget extends StatelessWidget {
  final ImagesSlide imagesSlide;

  ImagesSlideWidget(this.imagesSlide);

  @override
  Widget build(BuildContext context) {
    if (imagesSlide.images.isEmpty) {
      print(
          'empty image slide with id ${imagesSlide.id} of briefing ${imagesSlide.briefingId}');
      return Center(child: Text('no images'));
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: <Widget>[
          Text('do something with fixed height here...'),
          Flexible(
            child: ListView(
              itemExtent: 140.0,
              children: imagesSlide.images
                  .map((e) => Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Image.file(
                            e.imageFile,
                            height: 120,
                            width: 120,
                            fit: BoxFit.cover,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(e.description),
                          ),
                        ],
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
//      child: Column(children: <Widget>[
//        Text(imagesSlide.images.first.description),
//        Flexible(child: Image.file(imagesSlide.images.first.imageFile)),
//      ]),
    );
  }
}
