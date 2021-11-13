import 'package:flutter/material.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';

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
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      title: I18n.of(context)!.imagesSlideDefaultName.toUpperCase(),
      iconData: PppIcons.add_slide_image,
      onTap: createSlide,
    );
  }

  @override
  Widget buildWidget(Slide slide) {
    if (slide is ImagesSlide) return ImagesSlideWidget(slide);
    return ErrorContainer('Slide is not of type ImagesSlide');
  }

  @override
  String getDefaultName(BuildContext context) {
    return I18n.of(context)!.imagesSlideDefaultName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context)!.imagesSlideEditHint.toLowerCase();
  }
}

class ImagesSlideWidget extends StatelessWidget {
  final ImagesSlide imagesSlide;

  ImagesSlideWidget(this.imagesSlide);

  @override
  Widget build(BuildContext context) {
//    if (imagesSlide.images.isEmpty) {
//      print(
//          'empty image slide with id ${imagesSlide.id} of briefing ${imagesSlide.briefingId}');
//      return Center(child: Text('no images'));
//    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton(
                onPressed: () async {
                  final repo = Provider.of<Repository>(context, listen: false);
                  final insertPosition = imagesSlide.images.length;

                  final imageFileName =
                      await getNameOfPickedAndProcessedImageFor(imagesSlide);

                  if (imageFileName != null) {
                    imagesSlide.addImage(
                        image: imageFileName,
                        description:
                            'new image\n${DateTime.now().toIso8601String()}');
                    imagesSlide.moveImage(from: insertPosition, to: 0);
                  }
                  await repo.updateSlideDataOf(imagesSlide);
                },
                child: Text('add image'),
              ),
              TextButton(
                  onPressed: (imagesSlide.images.isNotEmpty)
                      ? () {
                          final repo =
                              Provider.of<Repository>(context, listen: false);
                          imagesSlide.removeImageAt(0);
                          repo.updateSlideDataOf(imagesSlide);
                        }
                      : null,
                  child: Text(
                    'delete #0',
                    style: TextStyle(
                        color: (imagesSlide.images.isNotEmpty)
                            ? Colors.red
                            : Colors.grey),
                  )),
            ],
          ),
          Flexible(
            child: ListView(
              itemExtent: 140.0,
              children: imagesSlide.images
                  .map((e) => Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          (e.imageFile != null)
                              ? Image.file(
                                  e.imageFile!,
                                  height: 120,
                                  width: 120,
                                  fit: BoxFit.cover,
                                )
                              : Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Container(
                                        width: 120,
                                        height: 120,
                                        child: Placeholder()),
                                    TextButton(
                                      style: ButtonStyle(
                                        backgroundColor:
                                            MaterialStateProperty.all(
                                          Colors.amber,
                                        ),
                                      ),
                                      onPressed: () {
                                        print('pressed.');
                                      },
                                      child: Text('add'),
                                    ),
                                  ],
                                ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(e.description!),
                          ),
                        ],
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
