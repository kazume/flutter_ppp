import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/colored_safe_area.dart';
import 'package:ppp/ui/common/spacers.dart';
import 'package:ppp/ui/constants.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';

class FullscreenDialogFrame extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final Widget? content;
  final bool useCloseForLeading;
  final Color? backgroundColor;

  FullscreenDialogFrame({
    this.title,
    this.subtitle,
    this.content,
    this.useCloseForLeading = true,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return ColoredSafeArea(
      topColor: backgroundColor ?? Colors.white,
      bottomColor: backgroundColor ?? Colors.white,
      child: Theme(
        data: Theme.of(context).copyWith(
          scaffoldBackgroundColor:
              ColorPalette.fullscreenDialogScaffoldBackgroundColor,
        ),
        child: Scaffold(
          backgroundColor: backgroundColor,
          appBar: PppAppBar(
            showLeading: true,
            useCloseForLeading: useCloseForLeading,
            backgroundColor: backgroundColor,
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _getTitle(),
              _getSubtitle(),
              VerticalSpacer(_hasTitleOrSubtitle() ? 24.0 : 0.0),
              Expanded(child: content ?? Container()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _getTitle() {
    return title != null
        ? Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: kHorizontalContentPadding,
            ),
            child: Text(
              title!.toUpperCase(),
              style: GoogleFonts.oswald(
                fontWeight: FontWeight.w500,
                fontSize: 26.0,
              ),
            ),
          )
        : Container();
  }

  Widget _getSubtitle() {
    return subtitle != null
        ? Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: kHorizontalContentPadding,
            ),
            child: Text(
              subtitle!.toLowerCase(),
              style: GoogleFonts.roboto(fontSize: 12.0),
            ),
          )
        : Container();
  }

  bool _hasTitleOrSubtitle() {
    return title != null || subtitle != null;
  }
}
