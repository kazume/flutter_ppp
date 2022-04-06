import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/screens/cs_debug.dart';

class PppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final bool showLeading;
  final bool useCloseForLeading;
  final List<Widget>? actions;
  final Color? backgroundColor;

  const PppAppBar({
    Key? key,
    this.title,
    this.showLeading = false,
    this.useCloseForLeading = true,
    this.actions,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Size get preferredSize => Size(double.infinity, kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor,
      automaticallyImplyLeading: false,
      leading: showLeading
          ? Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: IconButton(
                icon: Icon(useCloseForLeading ? Icons.close : Icons.arrow_back),
                onPressed: () => Navigator.of(context).pop(),
              ),
            )
          : null,
      centerTitle: false,
      title: title,
      elevation: 0.0,
      actions: actions,//_buildActions(context),
    );
  }

  List<Widget> _buildActions(BuildContext context) {
    return [
      ...?actions,
      if (kDebugMode) _buildDebugButton(context),
    ];
  }

  Widget _buildDebugButton(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.bug_report),
      onPressed: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => CsDebugScreen()));
        //print('debug me');
      },
    );
  }
}

class PppBottomAppBar extends StatelessWidget {
  final Color bottomBarColor;
  final Widget? leftIconButton;
  final Widget? rightIconButton;
  final Widget? content;

  PppBottomAppBar.colored({
    this.leftIconButton,
    this.rightIconButton,
    Color? color,
    this.content,
  }) : this.bottomBarColor =
            color != null ? color : ColorPalette.secondaryBottomBarColor;

  PppBottomAppBar.white({
    this.leftIconButton,
    this.rightIconButton,
    this.content,
  }) : this.bottomBarColor = ColorPalette.primaryBottomBarColor;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      elevation: 0.0,
      shape: CircularNotchedRectangle(),
      color: bottomBarColor,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 2.0),
            child: leftIconButton,
          ),
          Expanded(
            child: content ?? Container(height: 0.0),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 2.0),
            child: rightIconButton,
          ),
        ],
      ),
    );
  }
}
