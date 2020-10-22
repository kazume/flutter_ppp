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

  BottomBarFrame.colored({
    this.appBar,
    this.bottomAppBar,
    this.content,
    this.fabAction,
    this.fabBackgroundColor,
    this.fabIcon,
  }) : this._scaffoldBackgroundColor =
            ColorPalette.secondaryScaffoldBackgroundColor;

  BottomBarFrame.white({
    @required this.content,
    this.fabAction,
    this.fabIcon,
    this.fabBackgroundColor,
    this.appBar,
    this.bottomAppBar,
  }) : this._scaffoldBackgroundColor =
            ColorPalette.primaryScaffoldBackgroundColor;

  @override
  _BottomBarFrameState createState() => _BottomBarFrameState();
}

class _BottomBarFrameState extends State<BottomBarFrame> {
  final _bloc = BottomBarFrameBloc();
  int _keyboardListenerId;

  @override
  void initState() {
    super.initState();
    _keyboardListenerId = KeyboardVisibilityNotification().addNewListener(
      onChange: (bool visible) {
        _bloc.setFabVisible(!visible);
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

  @override
  void dispose() {
    KeyboardVisibilityNotification().removeListener(_keyboardListenerId);
    _bloc.dispose();
    super.dispose();
  }

  Widget _buildFab() {
    if (widget.fabIcon == null) return null;
    return StreamBuilder<bool>(
      stream: _bloc.isFabVisible,
      builder: (context, snapshot) {
        return Visibility(
          visible: snapshot.data == true,
          child: FloatingActionButton(
            child: widget.fabIcon,
            //heroTag: UniqueKey(),
            elevation: 0.0,
            backgroundColor: widget.fabBackgroundColor,
            onPressed: widget.fabAction,
          ),
        );
      },
    );
  }
}

class BottomBarFrameBloc {
  final _fabVisibility = BehaviorSubject.seeded(true);

  ValueStream<bool> get isFabVisible => _fabVisibility.stream;

  void dispose() {
    _fabVisibility.close();
  }

  void setFabVisible(bool visible) {
    _fabVisibility.add(visible);
  }
}
