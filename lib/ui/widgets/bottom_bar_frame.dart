import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/widgets/colored_safe_area.dart';
import 'package:ppp/ui/widgets/ppp_app_bars.dart';

class BottomBarFrame extends StatelessWidget {
  final Widget content;
  final VoidCallback fabAction;
  final Icon fabIcon;
  final Color fabBackgroundColor;
  final PppAppBar appBar;
  final PppBottomAppBar bottomAppBar;
  final Color _scaffoldBackgroundColor;

  BottomBarFrame.white({
    @required this.content,
    this.fabAction,
    this.fabIcon,
    this.fabBackgroundColor,
    this.appBar,
    this.bottomAppBar,
  }) : this._scaffoldBackgroundColor =
            ColorPalette.primaryScaffoldBackgroundColor;

  BottomBarFrame.colored({
    this.content,
    this.fabAction,
    this.fabIcon,
    this.fabBackgroundColor,
    this.appBar,
    this.bottomAppBar,
  }) : this._scaffoldBackgroundColor =
            ColorPalette.secondaryScaffoldBackgroundColor;

  @override
  Widget build(BuildContext context) {
    return ColoredSafeArea(
      topColor: ColorPalette.primaryColor,
      bottomColor: bottomAppBar.bottomBarColor,
      child: Theme(
        data: Theme.of(context).copyWith(
          scaffoldBackgroundColor: _scaffoldBackgroundColor,
        ),
        child: Scaffold(
          extendBody: true,
          appBar: appBar,
          body: Padding(
            padding: const EdgeInsets.only(bottom: kToolbarHeight * 1.5),
            child: content,
          ),
          floatingActionButton: _buildFab(),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: bottomAppBar,
        ),
      ),
    );
  }

  FloatingActionButton _buildFab() {
    return FloatingActionButton(
      child: fabIcon,
      elevation: 0.0,
      backgroundColor: fabBackgroundColor,
      onPressed: fabAction,
    );
  }
}
