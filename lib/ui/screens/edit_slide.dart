import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/data/model/slide.dart';
import 'package:ppp/data/repository.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/colored_safe_area.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:ppp/ui/slides/slide_widget_factory.dart';
import 'package:provider/provider.dart';

class EditSlideScreen extends StatelessWidget {
  final Slide slide;

  EditSlideScreen({required this.slide});

  @override
  Widget build(BuildContext context) {
    final repository = Provider.of<Repository>(context);
    return ColoredSafeArea(
      topColor: ColorPalette.primaryColor,
      child: Scaffold(
        backgroundColor: ColorPalette.primaryColor,
        //appBar: PppAppBar(
        //  leadingIcon: Icon(PppIcons.ui_undo),
        //  leadingAction: () => repository.discardEditOfSlide(slide),
        //),
        body: Column(
          children: <Widget>[
            Stack(
              children: [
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
                            vertical: 4.0, horizontal: 8.0),
                        //adds padding inside the button
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        //limits the touch area to the button area
                        minWidth: 0,
                        //wraps child's width
                        height: 0,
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
                            'Discard',
                            style: TextStyle(
                              color: ColorPalette.primaryTextColor,
                            ),
                          ),
                          onPressed: () async {
                            await repository.discardEditOfSlide(slide);
                            Navigator.of(context).pop();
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
                            vertical: 4.0, horizontal: 8.0),
                        //adds padding inside the button
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        //limits the touch area to the button area
                        minWidth: 0,
                        //wraps child's width
                        height: 0,
                        //wraps child's height
                        child: TextButton(
                          style: ButtonStyle(
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6.0),
                              ),
                            ),
                            backgroundColor: MaterialStateProperty.all(
                              ColorPalette.editScreenFabColor,
                            ),
                          ),
                          child: Text(
                            'Save',
                            style: TextStyle(color: Colors.white),
                          ),
                          onPressed: () async {
                            //print(slide);
                            await repository.commitEditOfSlide(slide);
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                // Center(
                //   child: Column(
                //     children: [
                //       Text(
                //         'Edit slide',
                //         style: GoogleFonts.roboto(fontWeight: FontWeight.w500),
                //       ),
                //       Text(
                //         SlideWidgetFactory.getEditHintFor(
                //           context: context,
                //           type: slide.type,
                //         ),
                //         style: GoogleFonts.roboto(fontSize: 11.0),
                //       ),
                //     ],
                //   ),
                // ),
              ],
            ),
            VerticalSpacer(12.0),
            Divider(height: 5.0),
            Expanded(
              child: ColoredSafeArea(
                bottomColor: Colors.white,
                child: SlideWidgetFactory.getEditWidgetFor(
                  slide: slide,
                ),
              ),
            ),
          ],
        ),
        //fabIcon: Icon(Icons.check),
        //fabAction: () async {
        //  //print(slide);
        //  await repository.commitEditOfSlide(slide);
        //  Navigator.of(context).pop();
        //},
        //fabBackgroundColor: ColorPalette.editScreenFabColor,
        bottomNavigationBar: PppBottomAppBar.colored(
          leftIconButton: IconButton(
            icon: Icon(Icons.info_outline), onPressed: () {},
          ),
          content: Text(
            SlideWidgetFactory.getEditHintFor(
              context: context,
              type: slide.type,
            ),
            style: GoogleFonts.roboto(fontSize: robotoStandardFontSize),
          ),
        ),
      ),
    );
  }
}
