import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/widgets/colored_safe_area.dart';
import 'package:ppp/ui/widgets/ppp_app_bars.dart';
import 'package:ppp/ui/widgets/spacers.dart';

class FullscreenDialogFrame extends StatelessWidget {
  final Widget content;
  final String title;
  final String subtitle;

  FullscreenDialogFrame({
    @required this.content,
    @required this.title,
    @required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return ColoredSafeArea(
      topColor: Colors.white,
      child: Theme(
        data: Theme.of(context).copyWith(scaffoldBackgroundColor: Colors.white),
        child: Scaffold(
          appBar: PppAppBar(),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: kHorizontalContentPadding),
                child: Text(
                  (title ?? 'title').toUpperCase(),
                  style: GoogleFonts.oswald(
                    fontWeight: FontWeight.w500,
                    fontSize: 26.0
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: kHorizontalContentPadding),
                child: Text((subtitle ?? 'subtitle').toLowerCase(),
                    style: GoogleFonts.roboto(
                        fontSize: 12.0
                    )),
              ),
              VerticalSpacer(24.0),
              Expanded(child: content),
            ],
          ),
        ),
      ),
    );
    ;
  }
}
