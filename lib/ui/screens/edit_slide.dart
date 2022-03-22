import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/app/i18n.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/colored_safe_area.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/extensions.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';

class EditSlideScreen extends StatefulWidget {
  final Slide slide;

  EditSlideScreen(Slide s) : slide = s.copy();

  @override
  State<EditSlideScreen> createState() => _EditSlideScreenState();
}

class _EditSlideScreenState extends State<EditSlideScreen>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    duration: const Duration(milliseconds: 200),
    vsync: this,
  );
  late final Animation<double> opacityIncrease = Tween<double>(
    begin: 0.0,
    end: 1.0,
  ).animate(
    CurvedAnimation(
      parent: _controller,
      curve: Interval(
        0.0,
        1.0,
        curve: Curves.easeInOutBack,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final repository = Provider.of<Repository>(context);
    return WillPopScope(
      onWillPop: () async {
        _controller..repeatEx(times: 2)..forward();
        return false;
      }, // force the user to use save or discard
      child: ColoredSafeArea(
        topColor: ColorPalette.primaryColor,
        child: Scaffold(
          backgroundColor: ColorPalette.primaryColor,
          body: Column(
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 17.0,
                      top: 10.0,
                    ),
                    child: ButtonTheme(
                      padding: EdgeInsets.symmetric(
                        vertical: 4.0,
                        horizontal: 8.0,
                      ),
                      //adds padding inside the button
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      //limits the touch area to the button area
                      minWidth: 0,
                      //wraps child's width
                      height: 0,
                      child: AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) {
                          return Container(
                            decoration: BoxDecoration(
                              color: ColorPalette.dismissibleBackgroundColor
                                  .withOpacity(_controller.value),
                              borderRadius: BorderRadius.circular(6.0),
                            ),
                            child: TextButton(
                              style: ButtonStyle(
                                shape: MaterialStateProperty.all<
                                    RoundedRectangleBorder>(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6.0),
                                  ),
                                ),
                              ),
                              child: Text(
                                I18n.of(context).editScreenDiscardButtonText,
                                style: TextStyle(
                                  color: ColorPalette.primaryTextColor,
                                ),
                              ),
                              onPressed: () async {
                                Navigator.of(context).pop();
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      right: 22.0,
                      top: 10.0,
                    ),
                    child: ButtonTheme(
                      padding: EdgeInsets.symmetric(
                        vertical: 4.0,
                        horizontal: 8.0,
                      ),
                      //adds padding inside the button
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      //limits the touch area to the button area
                      minWidth: 0,
                      //wraps child's width
                      height: 0,
                      //wraps child's height
                      child: TextButton(
                        style: ButtonStyle(
                          shape:
                              MaterialStateProperty.all<RoundedRectangleBorder>(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6.0),
                            ),
                          ),
                          backgroundColor: MaterialStateProperty.all(
                            ColorPalette.editScreenFabColor,
                          ),
                        ),
                        child: Text(
                          I18n.of(context).editScreenSaveButtonText,
                          style: TextStyle(color: Colors.white),
                        ),
                        onPressed: () async {
                          await widget.slide.commit();
                          await repository.updateSlide(widget.slide);
                          Navigator.of(context).pop();
                        },
                      ),
                    ),
                  ),
                ],
              ),
              VerticalSpacer(12.0),
              Divider(height: 5.0),
              Expanded(
                child: ColoredSafeArea(
                  bottomColor: Colors.white,
                  child: SlideWidgetFactory.getEditWidgetFor(
                    slide: widget.slide,
                  ),
                ),
              ),
            ],
          ),
          bottomNavigationBar: PppBottomAppBar.colored(
            leftIconButton: IconButton(
              icon: Icon(Icons.info_outline),
              onPressed: () {},
            ),
            content: Text(
              SlideWidgetFactory.getEditHintFor(
                context: context,
                type: widget.slide.type,
              ),
              style: GoogleFonts.roboto(fontSize: robotoStandardFontSize),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
