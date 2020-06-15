import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/screens/debug/cs_debug_screen.dart';
import 'package:ppp/ui/widgets/colored_safe_area.dart';

class BaseScreen extends StatelessWidget {
  final Widget content;
  final FloatingActionButton floatingActionButton;
  final IconButton leftBottomBarIconButton;
  final IconButton rightBottomBarIconButton;
  final Widget appBarTitle;

  BaseScreen({
    @required this.content,
    @required this.floatingActionButton,
    @required this.leftBottomBarIconButton,
    @required this.rightBottomBarIconButton,
    this.appBarTitle,
  });

  @override
  Widget build(BuildContext context) {
    return ColoredSafeArea(
      topColor: ColorPalette.primaryColor,
      bottomColor: ColorPalette.primaryColor,
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: content,
        floatingActionButton: floatingActionButton,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: _buildBottomAppBar(),
      ),
    );
  }

  Widget _buildBottomAppBar() {
    return BottomAppBar(
      elevation: 0.0,
      shape: CircularNotchedRectangle(),
      color: ColorPalette.primaryBottomBarColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 2.0),
            child: leftBottomBarIconButton,
          ),
          Padding(
            padding: const EdgeInsets.only(right: 2.0),
            child: rightBottomBarIconButton,
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return AppBar(
      centerTitle: false,
      title: appBarTitle,
      elevation: 0.0,
      actions: [
        if (kDebugMode) _buildDebugButton(context),
      ],
    );
  }

  Widget _buildDebugButton(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.bug_report),
      onPressed: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => CsDebugScreen()));
        print('debug me');
      },
    );
  }
}
