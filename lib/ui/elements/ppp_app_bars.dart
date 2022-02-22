import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/screens/cs_debug.dart';

class PppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final bool showLeading;
  final List<Widget>? actions;

  const PppAppBar({
    Key? key,
    this.title,
    this.showLeading = false,
    this.actions,
  }) : super(key: key);

  @override
  Size get preferredSize => Size(double.infinity, kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      //systemOverlayStyle: SystemUiOverlayStyle.light,
      leading: showLeading
          ? Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: IconButton(
                icon: Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            )
          : null,
      centerTitle: false,
      title: title,
      elevation: 0.0,
      actions: _buildActions(context),
    );
  }

  List<Widget> _buildActions(BuildContext context) {
    // TODO: remove debug button for release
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
        print('debug me');
      },
    );
  }
}

class PppBottomAppBar extends StatelessWidget {
  final Color bottomBarColor;
  final IconButton? leftIconButton;
  final IconButton? rightIconButton;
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
