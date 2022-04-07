import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/model/slides/images_slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/error_container.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/empty_state.dart';
import 'package:ppp/ui/elements/name_and_content_frames.dart';
import 'package:ppp/ui/elements/ppp_buttons.dart';
import 'package:ppp/ui/elements/ppp_dialogs.dart';
import 'package:ppp/ui/elements/ppp_dismissible_background.dart';
import 'package:ppp/ui/elements/summary_widget.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';
import 'package:reorderables/reorderables.dart';

class ImagesSlideWidgetBuilder implements SlideWidgetBuilder {
  @override
  Widget buildEditWidget(Slide slide) {
    if (slide is ImagesSlide) {
      return ImageSlideEditWidget(slide);
    }
    return ErrorContainer('Slide is not of typeImageSlide');
  }

  @override
  Widget buildSummaryWidget(BuildContext context, VoidCallback createSlide) {
    return SummaryWidget(
      sortOrder: 5,
      semanticsLabel: I18n.of(context).imagesSlideDefaultName.toUpperCase(),
      assetPath: 'assets/svg/moodboard.svg',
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
    return I18n.of(context).imagesSlideDefaultName.toUpperCase();
  }

  @override
  String getEditHint(BuildContext context) {
    return I18n.of(context).imagesSlideEditHint.toLowerCase();
  }
}

const cardOffset = 10.0;
const cardPaddingLeft = 40.0;
const cardTextHeight = 80.0;

class ImagesSlideWidget extends StatefulWidget {
  final ImagesSlide imagesSlide;

  ImagesSlideWidget(this.imagesSlide) : super(key: UniqueKey());

  @override
  State<ImagesSlideWidget> createState() => _ImagesSlideWidgetState();
}

class _ImagesSlideWidgetState extends State<ImagesSlideWidget>
    with SingleTickerProviderStateMixin {
  bool _isAnimating = false;
  bool _isHintShowing = true;
  late final parent = AnimationController(
    duration: Duration(milliseconds: 500),
    vsync: this,
  )..addListener(() => _isHintShowing = false);

  late final _horizontalTween = Tween<double>(
    begin: 0,
    end: MediaQuery.of(context).size.width,
  );

  late final _verticalTween = Tween<double>(
    begin: cardOffset,
    end: 0,
  );

  late final _opacityTween = Tween<double>(
    begin: 0,
    end: 1,
  );
  late final _opacityAnimation = _opacityTween.animate(
    CurvedAnimation(
      parent: parent,
      curve: Interval(
        0.1,
        0.3,
        curve: Curves.linear,
      ),
    ),
  );

  late final _otherCardAnimation = _verticalTween.animate(
    CurvedAnimation(
      parent: parent,
      curve: Interval(
        0.3,
        1.0,
        curve: Curves.linear,
      ),
    ),
  );
  late final _topCardAnimation = _horizontalTween.animate(
    CurvedAnimation(
      parent: parent,
      curve: Interval(
        0.0,
        0.8,
        curve: Curves.easeInBack,
      ),
    ),
  );

  late final _cards = <ImageCard>[];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadCards();
    _isHintShowing = _cards.length > 1;
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (_) => false,
      child: NameAndContentFrame(
        slide: widget.imagesSlide,
        child: widget.imagesSlide.images.isNotEmpty
            ? Column(
                children: [
                  GestureDetector(
                    onTap: _isAnimating ? null : _shuffleCards,
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.width +
                          cardTextHeight -
                          (cardPaddingLeft * 2) +
                          cardOffset * 2 +
                          2.0, // add margin to prevent bottom of
                      // card animation to have overlap
                      child: Stack(
                        children: _buildStackChildren(),
                      ),
                    ),
                  ),
                  AnimatedOpacity(
                    duration: Duration(milliseconds: 200),
                    opacity: _isHintShowing ? 1.0 : 0.0,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 16.0),
                      child: Text(
                        I18n.of(context).imagesSlideTapToCycleHint,
                        style: GoogleFonts.roboto(
                          fontSize: 11,
                          color: ColorPalette.alternateRowTextColor,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : EmptySlideContent(),
      ),
    );
  }

  List<Widget> _buildStackChildren() {
    if (_cards.length == 1) {
      return [
        Positioned(
          left: cardPaddingLeft,
          top: 0.0,
          child: _cards[0],
        ),
      ];
    } else if (_cards.length == 2) {
      return [
        Positioned(
          left: cardPaddingLeft,
          top: cardOffset,
          child: FadeTransition(
            opacity: _opacityAnimation,
            child: _cards[1],
          ),
        ),
        AnimatedBuilder(
          animation: _otherCardAnimation,
          builder: (BuildContext context, Widget? child) {
            return Positioned(
              left: cardPaddingLeft,
              top: _otherCardAnimation.value,
              child: _cards[1],
            );
          },
        ),
        AnimatedBuilder(
          animation: _topCardAnimation,
          builder: (BuildContext context, Widget? child) {
            return Positioned(
              left: cardPaddingLeft + _topCardAnimation.value,
              top: 0.0,
              child: _cards[0],
            );
          },
        ),
      ];
    } else {
      return [
        Positioned(
          left: cardPaddingLeft,
          top: cardOffset * 2,
          child: FadeTransition(
            opacity: _opacityAnimation,
            child: _cards[2],
          ),
        ),
        AnimatedBuilder(
          animation: _otherCardAnimation,
          builder: (BuildContext context, Widget? child) {
            return Positioned(
              left: cardPaddingLeft,
              top: _otherCardAnimation.value + cardOffset,
              child: _cards[2],
            );
          },
        ),
        AnimatedBuilder(
          animation: _otherCardAnimation,
          builder: (BuildContext context, Widget? child) {
            return Positioned(
              left: cardPaddingLeft,
              top: _otherCardAnimation.value,
              child: _cards[1],
            );
          },
        ),
        AnimatedBuilder(
          animation: _topCardAnimation,
          builder: (BuildContext context, Widget? child) {
            return Positioned(
              left: cardPaddingLeft + _topCardAnimation.value,
              top: 0.0,
              child: _cards[0],
            );
          },
        ),
      ];
    }
  }

  void _shuffleCards() {
    _isAnimating = true;
    parent.forward().then((_) {
      setState(() {
        _rearrangeCards();
      });
      parent.reset();
      _isAnimating = false;
    });
  }

  void _loadCards() {
    _cards.clear();
    final images = widget.imagesSlide.images;
    images.asMap().forEach((index, image) {
      _cards.add(
        ImageCard(
          width: MediaQuery.of(context).size.width - cardPaddingLeft * 2,
          imageWithDescription: image,
          singleCard: images.length == 1,
        ),
      );
    });
  }

  void _rearrangeCards() {
    final topCard = _cards.removeAt(0);
    _cards.add(topCard);
  }

  @override
  void dispose() {
    //parent.dispose(); // TODO: throws an error, works if not disposing though
    super.dispose();
  }
}

const maxNumberOfImages = 12;

class ImageSlideEditWidget extends StatefulWidget {
  final ImagesSlide imagesSlide;

  ImageSlideEditWidget(this.imagesSlide);

  @override
  _ImageSlideEditWidgetState createState() => _ImageSlideEditWidgetState();
}

class _ImageSlideEditWidgetState extends State<ImageSlideEditWidget> {
  final _controller = ScrollController();

  @override
  Widget build(BuildContext context) {
    return SliverEditableNameAndContentFrame(
      slide: widget.imagesSlide,
      controller: _controller,
      showContent: false,
      slivers: [
        ReorderableSliverList(
          key: UniqueKey(),
          onReorder: (oldIndex, newIndex) {
            widget.imagesSlide.moveImage(
              from: oldIndex,
              to: newIndex,
            );
            setState(() {});
          },
          delegate: ReorderableSliverChildListDelegate(
            _buildChildren(),
          ),
        ),
      ],
      sliverFillRemaining: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VerticalSpacer(8.0),
          _buildAddIcon(),
        ],
      ),
    );
  }

  List<Widget> _buildChildren() {
    final children = <Widget>[];
    widget.imagesSlide.images.asMap().forEach((index, image) {
      children.add(
        Dismissible(
          key: Key('$index'),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: kHorizontalContentPadding,
            ),
            child: EditableImageTile(
              imagesSlide: widget.imagesSlide,
              index: index,
            ),
          ),
          onDismissed: (_) {
            widget.imagesSlide.removeImageAt(index);
            setState(() {});
          },
          //direction: DismissDirection.endToStart,
          background: PppDismissibleBackground(),
          secondaryBackground: PppDismissibleBackground(
            direction: DismissDirection.startToEnd,
          ),
        ),
      );
    });
    return children;
  }

  final iconSize = 36.0;
  final avatarSize = 56.0;

  Widget _buildAddIcon() {
    return widget.imagesSlide.images.length < maxNumberOfImages
        ? Padding(
            padding: const EdgeInsets.only(
              left: kHorizontalContentPadding + 34,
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
                onPressed: () {
                  _pickImage(
                    context,
                    widget.imagesSlide,
                    picSettingFinished: () => setState(() {}),
                  ).then((_) {
                    setState(() {});
                    // TODO: not working (UI thread blocked)
                    Future.delayed(
                      afterAddScrollDelay,
                          () => _controller.animateTo(
                        _controller.position.maxScrollExtent,
                        duration: Duration(milliseconds: 500),
                        curve: Curves.fastOutSlowIn,
                      ),
                    );
                  });
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(8.0)),
                ),
              ),
            ),
          )
        : Container();
  }
}

Future<void> _pickImage(
  BuildContext context,
  ImagesSlide imagesSlide, {
  int? position,
  VoidCallback? picSettingFinished,
}) async {
  final status = await Permission.photos.request();
  final Repository? repository = (picSettingFinished != null)
      ? Provider.of<Repository>(context, listen: false)
      : null;
  if (status.isGranted || status.isLimited) {
    final _updatePickedImage =
        (String? imageFileName, int? imgPosition, bool saveEnabled) {
      //print('_updatePickedImage($imageFileName) @pos $imgPosition');
      if (imageFileName != null) {
        if (imgPosition == null) {
          imagesSlide.addImage(
            image: imageFileName,
            description: '',
          );
        } else {
          imagesSlide.setImageAt(
            imgPosition,
            imageFileName,
          );
        }
        picSettingFinished?.call();
        repository?.setSaveEnabled(saveEnabled);
      }
    };

    final callbackImagePosition = position ?? imagesSlide.images.length;
    final imageFileName = await getNameOfPickedAndProcessedImageFor(
      imagesSlide,
      processingCompleteCallback: (s) =>
          _updatePickedImage(s, callbackImagePosition, true),
    );
    _updatePickedImage(imageFileName, position, false);
  } else {
    // TODO: I18n
    PppConfirmationDialog(
      title: 'Permission needed',
      content: Text(
        'Pitchable needs permission to access your photos in order to add them.\nYou can change this in the settings of your device.',
      ),
      negativeButtonText: 'OPEN SETTINGS',
      onNegativeButtonPressed: () => openAppSettings(),
      positiveButtonText: 'OK',
      onPositiveButtonPressed: () => Navigator.of(context).pop(),
    ).show(context);
  }
}

class EditableImageTile extends StatefulWidget {
  final ImagesSlide imagesSlide;
  final int index;

  EditableImageTile({required this.imagesSlide, required this.index});

  @override
  _EditableImageTileState createState() => _EditableImageTileState();
}

class _EditableImageTileState extends State<EditableImageTile> {
  late final _controller = TextEditingController()
    ..text = widget.imagesSlide.images[widget.index].description ?? '';
  late final _focusNode = FocusNode()..selectAllOnFocus(_controller);

  @override
  Widget build(BuildContext context) {
    final imgFile = widget.imagesSlide.images[widget.index].imageFile;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: SizedBox(
        height: 100.0,
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 14.0),
              child: Icon(PppIcons.ui_reorder, size: 20.0),
            ),
            GestureDetector(
              onTap: () {
                _pickImage(
                  context,
                  widget.imagesSlide,
                  position: widget.index,
                  picSettingFinished: () => setState(() {}),
                ).then((_) => setState(() {}));
              },
              child: Container(
                height: 100.0,
                width: 100.0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  image: (imgFile != null)
                      ? DecorationImage(
                          fit: BoxFit.cover,
                          image: Image.file(
                            imgFile,
                          ).image,
                        )
                      : null,
                  border: (imgFile == null) ? Border.all() : null,
                ),
                child: (imgFile == null)
                    ? Center(
                        child: Text('...'),
                      )
                    : null,
              ),
            ),
            HorizontalSpacer(12.0),
            Expanded(
              child: SizedBox(
                height: 100.0,
                child: Center(
                  child: TextField(
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.zero,
                      border: InputBorder.none,
                      focusedBorder: InputBorder.none,
                      enabledBorder: InputBorder.none,
                      errorBorder: InputBorder.none,
                      disabledBorder: InputBorder.none,
                      isDense: true,
                      hintText: I18n.of(context).imageDescriptionHint,
                      hintStyle: GoogleFonts.oswald(
                        fontSize: oswaldStandardFontSize,
                        color: ColorPalette.editableHintColor,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    style: GoogleFonts.oswald(
                      fontSize: oswaldStandardFontSize,
                      fontWeight: FontWeight.w400,
                      color: ColorPalette.accentColor,
                    ),
                    textAlignVertical: TextAlignVertical.center,
                    maxLines: 3,
                    keyboardType: TextInputType.multiline,
                    textCapitalization: TextCapitalization.sentences,
                    textInputAction: TextInputAction.done,
                    enableSuggestions: true,
                    textAlign: TextAlign.start,
                    controller: _controller,
                    focusNode: _focusNode,
                    onChanged: (description) {
                      widget.imagesSlide.setDescriptionAt(
                        widget.index,
                        description,
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ImageCard extends StatelessWidget {
  final double width;
  final ImageWithDescription imageWithDescription;
  final double borderRadius;
  final double? elevation;
  final bool singleCard;

  const ImageCard({
    Key? key,
    required this.width,
    required this.imageWithDescription,
    this.borderRadius = 8.0,
    this.elevation,
    this.singleCard = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(0.0),
      elevation: elevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: SizedBox(
        height: width + cardTextHeight,
        width: width,
        child: Column(
          children: [
            Container(
              width: width,
              height: width,
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: Image.file(imageWithDescription.imageFile!).image,
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(borderRadius),
                  topRight: Radius.circular(borderRadius),
                ),
              ),
            ),
            Container(
              height: cardTextHeight,
              width: width,
              decoration: BoxDecoration(
                color: ColorPalette.evenBackgroundColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(borderRadius),
                  bottomRight: Radius.circular(borderRadius),
                ),
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    16.0,
                    0.0,
                    8.0,
                    4.0,
                  ),
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 30.0),
                          child: Text(
                            imageWithDescription.description ?? '',
                            style: GoogleFonts.roboto(height: 1.5),
                            maxLines: 2,
                            textAlign: TextAlign.left,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      if (!singleCard)
                        Align(
                          alignment: Alignment.centerRight,
                          child: Icon(
                            Icons.arrow_forward_ios_sharp,
                            color: ColorPalette.alternateRowTextColor,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
