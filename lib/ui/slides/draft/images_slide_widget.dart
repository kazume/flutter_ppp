import 'dart:math' as math;

import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/common/column_builder.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_buttons.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';

import '../../colors.dart';
import '../../constants.dart';

class ImagesSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    return ImageSlideEditWidget(slide as ImagesSlide);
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

class ImagesSlideWidget extends StatefulWidget {
  final ImagesSlide imagesSlide;

  ImagesSlideWidget(this.imagesSlide);

  @override
  State<ImagesSlideWidget> createState() => _ImagesSlideWidgetState();
}

class _ImagesSlideWidgetState extends State<ImagesSlideWidget>
    with SingleTickerProviderStateMixin {
  final _viewPageController = PageController();
  double _currentPosition = 0.0;

  @override
  void initState() {
    super.initState();
    _viewPageController.addListener(() {
      final page = _viewPageController.page ?? 0.0;
      setState(() => _currentPosition = page);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tabSelectorWidth = 26.0;
    final spacer = 8.0;
    final rightSpacer = 8.0;
    final leftPadding = 40.0;
    final rightPadding = leftPadding - tabSelectorWidth - spacer;
    final imageWidth = MediaQuery.of(context).size.width -
        leftPadding -
        rightPadding -
        tabSelectorWidth -
        spacer -
        rightSpacer;
    return NotificationListener<ScrollNotification>(
      onNotification: (_) => true,
      child: widget.imagesSlide.images.isNotEmpty
          ? NameAndContentFrame(
              slide: widget.imagesSlide,
              isScrollable: false,
              child: Column(
                children: [
                  widget.imagesSlide.images.isNotEmpty
                      ? Padding(
                          padding: EdgeInsets.only(
                            left: leftPadding,
                            right: rightPadding + rightSpacer,
                          ),
                          child: Stack(
                            children: [
                              SizedBox(
                                width: imageWidth,
                                height: imageWidth,
                                child: PageView.builder(
                                  controller: _viewPageController,
                                  scrollDirection: Axis.vertical,
                                  itemCount: widget.imagesSlide.images.length,
                                  itemBuilder: (context, i) {
                                    return Image.file(
                                      widget.imagesSlide.images[i].imageFile!,
                                    );
                                  },
                                ),
                              ),
                              Positioned(
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: widget.imagesSlide.images.length > 1
                                      ? SizedBox(
                                          height: imageWidth,
                                          child: DotsIndicator(
                                            mainAxisSize: MainAxisSize.max,
                                            position: _currentPosition,
                                            axis: Axis.vertical,
                                            dotsCount: widget
                                                .imagesSlide.images.length,
                                            decorator: DotsDecorator(
                                              color: ColorPalette
                                                  .dividerColor, // Inactive color
                                              activeColor:
                                                  ColorPalette.accentColor,
                                            ),
                                          ),
                                        )
                                      : Container(
                                          width: tabSelectorWidth,
                                        ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : Container(),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: leftPadding * 1.5,
                      vertical: 24.0,
                    ),
                    child: Container(
                      //decoration: BoxDecoration(
                      //  border: Border.all(color: Colors.black),
                      //),
                      child: Center(
                        child: Opacity(
                          opacity: _getOpacity(),
                          child: Text(
                            _getDescription(),
                            style: GoogleFonts.roboto(
                              fontSize: robotoStandardFontSize,
                              color: ColorPalette.secondaryTextColor,
                              height: 1.75,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            )
          : Center(
              child: Text('no images message'),
            ),
    );
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton(
                onPressed: () async {
                  // CONTINUE HERE !!!
                  final repo = Provider.of<Repository>(context, listen: false);
                  final insertPosition = widget.imagesSlide.images.length;

                  final insertFirstPickLater = false;

                  if (insertFirstPickLater) {
                    widget.imagesSlide
                        .addImage(image: null, description: 'new image');
                    widget.imagesSlide.moveImage(from: insertPosition, to: 0);
                    repo.updateSlideDataOf(widget.imagesSlide);
                  }

                  final imageFileName =
                      await getNameOfPickedAndProcessedImageFor(
                          widget.imagesSlide);

                  if (insertFirstPickLater) {
                    widget.imagesSlide.setImageAt(0, imageFileName);
                  } else {
                    widget.imagesSlide.addImage(
                        image: imageFileName, description: 'new image');
                    widget.imagesSlide.moveImage(from: insertPosition, to: 0);
                  }
                  await repo.updateSlideDataOf(widget.imagesSlide);
                },
                child: Text('add image'),
              ),
              TextButton(
                  onPressed: () {
                    final repo =
                        Provider.of<Repository>(context, listen: false);
                    widget.imagesSlide.removeImageAt(0);
//                  imagesSlide.moveImage(from: 1, to: 0);
//                  imagesSlide.addImage(
//                      image: null, description: 'add new image here');
//                  imagesSlide.removeImageAt(imagesSlide.images.length - 1);
                    repo.updateSlideDataOf(widget.imagesSlide);
                  },
                  child: Text('delete #0')),
            ],
          ),
//          Padding(
//            padding: const EdgeInsets.all(8.0),
//            child: Text('do something with fixed height here...'),
//          ),
          Flexible(
            child: ListView(
              itemExtent: 140.0,
              children: widget.imagesSlide.images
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
//      child: Column(children: <Widget>[
//        Text(imagesSlide.images.first.description),
//        Flexible(child: Image.file(imagesSlide.images.first.imageFile)),
//      ]),
    );
  }

  String _getDescription() {
    int index =
        widget.imagesSlide.images.length == 1 ? 0 : _currentPosition.round();
    return widget.imagesSlide.images[index].description ?? '';
  }

  double _getOpacity() {
    var fraction = _currentPosition - _currentPosition.floor();
    fraction = math.min(fraction, 1 - fraction);
    return 1 - fraction * 2;
  }

  @override
  void dispose() {
    _viewPageController.dispose();
    super.dispose();
  }
}

class ImageSlideEditWidget extends StatefulWidget {
  final ImagesSlide imagesSlide;

  ImageSlideEditWidget(this.imagesSlide);

  @override
  _ImageSlideEditWidgetState createState() => _ImageSlideEditWidgetState();
}

class _ImageSlideEditWidgetState extends State<ImageSlideEditWidget> {
  late final _repository = Provider.of<Repository>(context, listen: false);

  @override
  Widget build(BuildContext context) {
    return EditableNameAndContentFrame(
      slide: widget.imagesSlide,
      showContent: false,
      child: _buildChild(),
    );
  }

  _buildChild() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildAddIcon(),
        VerticalSpacer(8.0),
        ColumnBuilder(
          itemCount: widget.imagesSlide.images.length,
          itemBuilder: (context, index) {
            final image = widget.imagesSlide.images[index];
            return Dismissible(
              key: UniqueKey(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: kHorizontalContentPadding,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: SizedBox(
                    height: 100.0,
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            //decoration: BoxDecoration(
                            //  border: Border.all(color: Colors.black),
                            //),
                            child: Image.file(image.imageFile!),
                          ),
                        ),
                        HorizontalSpacer(12.0),
                        Expanded(
                          child: Text(image.description ?? '(no description)'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              onDismissed: (_) {
                widget.imagesSlide.removeImageAt(index);
                _repository
                    .updateSlideDataOf(widget.imagesSlide)
                    .then((_) => setState(() {}));
              },
              direction: DismissDirection.endToStart,
              background: PppDismissibleBackground(),
            );
          },
        ),
      ],
    );
  }

  final iconSize = 36.0;
  final avatarSize = 56.0;

  Widget _buildAddIcon() {
    return Padding(
      padding: const EdgeInsets.only(
        left: kHorizontalContentPadding,
        right: kHorizontalContentPadding,
        bottom: 8.0,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: AvatarIconButton(
          backgroundColor: ColorPalette.accentColor,
          iconData: PppIcons.ui_row_add,
          iconSize: iconSize,
          buttonSize: avatarSize,
          iconColor: Colors.white,
          onPressed: _pickImage,
        ),
      ),
    );
  }

  void _pickImage() async {
    // CONTINUE HERE !!!
    final repo = Provider.of<Repository>(context, listen: false);
    final insertPosition = widget.imagesSlide.images.length;
    final insertFirstPickLater = false;
    if (insertFirstPickLater) {
      widget.imagesSlide.addImage(
        image: null,
        description: _debugGetRandomDescription(),
      );
      widget.imagesSlide.moveImage(from: insertPosition, to: 0);
      repo.updateSlideDataOf(widget.imagesSlide);
    }
    final imageFileName =
        await getNameOfPickedAndProcessedImageFor(widget.imagesSlide);
    if (insertFirstPickLater) {
      widget.imagesSlide.setImageAt(0, imageFileName);
    } else {
      widget.imagesSlide.addImage(
        image: imageFileName,
        description: _debugGetRandomDescription(),
      );
      widget.imagesSlide.moveImage(from: insertPosition, to: 0);
    }
    await repo
        .updateSlideDataOf(widget.imagesSlide)
        .then((_) => setState(() {}));
  }

  @Deprecated('Debug only')
  String _debugGetRandomDescription() {
    final strings = [
      'First Description - intentionally something long to demonstrate what the effect of ellipsising the text is beneath the picture.',
      'Something else',
      'Try me',
      'WTF',
      'All good',
    ];
    return strings[math.Random().nextInt(4)];
  }
}
