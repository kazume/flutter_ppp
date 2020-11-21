import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/screens/cs_debug.dart';
import 'package:ppp/ui/screens/try_something_screen.dart';

class PppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget title;
  final Icon leadingIcon;
  final VoidCallback leadingAction;
  final List<Widget> actions;

  const PppAppBar({
    Key key,
    this.title,
    this.leadingIcon = const Icon(Icons.close),
    this.leadingAction,
    this.actions,
  }) : super(key: key);

  @override
  Size get preferredSize => Size(double.infinity, kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final leading = Navigator.canPop(context)
        ? Padding(
            padding: const EdgeInsets.only(left: 8.0),
            child: IconButton(
              icon: leadingIcon,
              onPressed: () {
                if (leadingAction != null) {
                  leadingAction();
                }
                Navigator.of(context).pop();
              },
            ),
          )
        : null;
    return AppBar(
      leading: leading,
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
      if (kDebugMode) _buildTrySomethingButton(context),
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

  Widget _buildTrySomethingButton(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.local_drink),
      onPressed: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => TrySomethingScreen()));
      },
    );
  }
}

class PppBottomAppBar extends StatelessWidget {
  final Color bottomBarColor;
  final IconButton leftIconButton;
  final IconButton rightIconButton;

  PppBottomAppBar.colored({
    this.leftIconButton,
    this.rightIconButton,
    Color color,
  }) : this.bottomBarColor =
            color != null ? color : ColorPalette.secondaryBottomBarColor;

  PppBottomAppBar.white({
    this.leftIconButton,
    this.rightIconButton,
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
          Padding(
            padding: const EdgeInsets.only(right: 2.0),
            child: rightIconButton,
          ),
        ],
      ),
    );
  }
}
