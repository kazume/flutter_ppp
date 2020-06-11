import 'package:flutter/material.dart';
import 'package:ppp/ui/colors.dart';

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
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: appBarTitle,
        elevation: 0.0,
        actions: [
          _buildDebugButton(),
        ],
      ),
      body: content,
      floatingActionButton: floatingActionButton,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomAppBar(),
    );
  }

  Widget _buildBottomAppBar() {
    return BottomAppBar(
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

  Widget _buildDebugButton() {
    return IconButton(
      icon: Icon(Icons.bug_report),
      onPressed: () {
        print('debug me');
      },
    );
  }
}
