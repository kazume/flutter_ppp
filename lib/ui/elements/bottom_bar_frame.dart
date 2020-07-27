import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:keyboard_visibility/keyboard_visibility.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/colored_safe_area.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:rxdart/rxdart.dart';

class BottomBarFrame extends StatefulWidget {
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
  _BottomBarFrameState createState() => _BottomBarFrameState();
}

class _BottomBarFrameState extends State<BottomBarFrame> {
  final bloc = BottomBarFrameBloc();
  int keyboardListenerId;

  @override
  void initState() {
    super.initState();
    keyboardListenerId = KeyboardVisibilityNotification().addNewListener(
      onChange: (bool visible) {
        bloc.setFabVisible(!visible);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ColoredSafeArea(
      topColor: ColorPalette.primaryColor,
      bottomColor: widget.bottomAppBar.bottomBarColor,
      child: Theme(
        data: Theme.of(context).copyWith(
          scaffoldBackgroundColor: widget._scaffoldBackgroundColor,
        ),
        child: Scaffold(
          appBar: widget.appBar,
          body: widget.content,
          floatingActionButton: _buildFab(),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: widget.bottomAppBar,
        ),
      ),
    );
  }

  Widget _buildFab() {
    if (widget.fabIcon == null) return null;
    return StreamBuilder<bool>(
      stream: bloc.isFabVisible,
      builder: (context, snapshot) {
        return Visibility(
          visible: snapshot.data == true,
          child: FloatingActionButton(
            child: widget.fabIcon,
            elevation: 0.0,
            backgroundColor: widget.fabBackgroundColor,
            onPressed: widget.fabAction,
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    KeyboardVisibilityNotification().removeListener(keyboardListenerId);
    bloc.dispose();
    super.dispose();
  }
}

class BottomBarFrameBloc {
  final _fabVisibility = BehaviorSubject.seeded(true);

  ValueStream<bool> get isFabVisible => _fabVisibility.stream;

  void setFabVisible(bool visible) {
    _fabVisibility.add(visible);
  }

  void dispose() {
    _fabVisibility.close();
  }
}
