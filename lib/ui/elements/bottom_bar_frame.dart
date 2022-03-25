import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:ppp/ui/colors.dart';
import 'package:ppp/ui/common/colored_safe_area.dart';
import 'package:ppp/ui/elements/ppp_app_bars.dart';
import 'package:rxdart/rxdart.dart';

class BottomBarFrame extends StatefulWidget {
  final Widget? content;
  final VoidCallback? fabAction;
  final Icon? fabIcon;
  final Color? fabBackgroundColor;
  final PppAppBar? appBar;
  final PppBottomAppBar? bottomAppBar;
  final Color _scaffoldBackgroundColor;
  final bool resizeToAvoidBottomInset;

  BottomBarFrame.briefing({
    this.appBar,
    this.bottomAppBar,
    this.content,
    this.fabAction,
    this.fabBackgroundColor,
    this.fabIcon,
    this.resizeToAvoidBottomInset = true,
  }) : this._scaffoldBackgroundColor =
            ColorPalette.secondaryScaffoldBackgroundColor;

  BottomBarFrame.home({
    required this.content,
    this.fabAction,
    this.fabIcon,
    this.fabBackgroundColor,
    this.appBar,
    this.bottomAppBar,
    this.resizeToAvoidBottomInset = true,
  }) : this._scaffoldBackgroundColor =
            ColorPalette.primaryScaffoldBackgroundColor;

  @override
  _BottomBarFrameState createState() => _BottomBarFrameState();
}

class _BottomBarFrameState extends State<BottomBarFrame> {
  final _bloc = BottomBarFrameBloc();

  @override
  Widget build(BuildContext context) {
    return ColoredSafeArea(
      bottomColor:
          widget.bottomAppBar?.bottomBarColor ?? ColorPalette.primaryColor,
      child: Theme(
        data: Theme.of(context).copyWith(
          scaffoldBackgroundColor: widget._scaffoldBackgroundColor,
        ),
        child: KeyboardVisibilityBuilder(
          builder: (_, isVisible) {
            return StreamBuilder<bool>(
              stream: _bloc.isFabVisible,
              builder: (_, snapshot) {
                return Scaffold(
                  resizeToAvoidBottomInset: widget.resizeToAvoidBottomInset,
                  extendBody: true,
                  appBar: widget.appBar,
                  body: NotificationListener<ScrollNotification>(
                    onNotification: (scrollNotification) {
                      if (scrollNotification is ScrollUpdateNotification) {
                        final scrollDelta = scrollNotification.scrollDelta;
                        if (scrollNotification.metrics.axis ==
                            Axis.horizontal) {
                          if (scrollDelta!.abs() > 10) {
                            _bloc.setFabVisible(true);
                          }
                        } else {
                          if (scrollDelta!.abs() > 1 &&
                              !scrollNotification.metrics.outOfRange) {
                            _bloc.setFabVisible(scrollDelta.isNegative);
                          }
                        }
                      }
                      return true;
                    },
                    child: widget.content!,
                  ),
                  floatingActionButton:
                      snapshot.data == true ? _buildFab() : null,
                  floatingActionButtonLocation:
                      FloatingActionButtonLocation.centerDocked,
                  bottomNavigationBar: widget.bottomAppBar,
                );
              },
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _bloc.dispose();
    super.dispose();
  }

  Widget? _buildFab() {
    if (widget.fabIcon == null) return null;
    return FloatingActionButton(
      child: widget.fabIcon,
      elevation: 0.0,
      backgroundColor: widget.fabBackgroundColor,
      onPressed: widget.fabAction,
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
