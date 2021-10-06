import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:rxdart/rxdart.dart';

// TODO: use this? SRP ftw

const alwaysScrollingExtend = 40.0;

class FabHidingScaffold extends StatefulWidget {
  final PreferredSizeWidget? appBar;
  final Widget? bottomBar;
  final Widget? body;
  final bool extendBody;
  final FloatingActionButtonLocation? floatingActionButtonLocation;
  final FloatingActionButton? floatingActionButton;

  FabHidingScaffold({
    this.appBar,
    this.bottomBar,
    this.body,
    this.extendBody = false,
    this.floatingActionButtonLocation,
    this.floatingActionButton,
  });

  @override
  _FabHidingScaffoldState createState() => _FabHidingScaffoldState();
}

class _FabHidingScaffoldState extends State<FabHidingScaffold> {
  final _FabHidingScaffoldBloc _bloc = _FabHidingScaffoldBloc();

  @override
  Widget build(BuildContext context) {
    final statusBarHeight = MediaQuery.of(context).padding.top;
    final navigationBarHeight = MediaQuery.of(context).padding.bottom;
    return KeyboardVisibilityBuilder(
      builder: (_, isVisible) {
        return StreamBuilder<bool>(
          stream: _bloc.isFabVisible.stream,
          builder: (_, snapshot) {
            return Scaffold(
              extendBodyBehindAppBar: true,
              extendBody: widget.extendBody,
              appBar: widget.appBar,
              body: NotificationListener<ScrollNotification>(
                onNotification: (scrollNotification) {
                  if (scrollNotification is ScrollUpdateNotification) {
                    final scrollDelta = scrollNotification.scrollDelta;
                    if (scrollNotification.metrics.axis == Axis.horizontal) {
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
                child: SingleChildScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  child: Container(
                    constraints: BoxConstraints(
                      minHeight: MediaQuery.of(context).size.height +
                          alwaysScrollingExtend,
                    ),
                    child: Column(
                      children: [
                        Container(
                          height: kToolbarHeight + statusBarHeight,
                        ),
                        widget.body!,
                        Container(
                          height: kToolbarHeight + navigationBarHeight,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              floatingActionButtonLocation: widget.floatingActionButtonLocation,
              floatingActionButton: snapshot.data != false && !isVisible
                  ? widget.floatingActionButton
                  : null,
              bottomNavigationBar: widget.bottomBar,
            );
          },
        );
      },
    );
  }

  @override
  void dispose() {
    _bloc.dispose();
    super.dispose();
  }
}

class _FabHidingScaffoldBloc {
  final isFabVisible = BehaviorSubject.seeded(true);

  void setFabVisible(bool visible) {
    isFabVisible.add(visible);
  }

  void dispose() {
    isFabVisible.close();
  }
}
