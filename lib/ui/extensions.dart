import 'package:flutter/material.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/ui/constants.dart';

extension FocusNodeUtilities on FocusNode {
  void selectAllOnFocus(TextEditingController controller) {
    this.addListener(() {
      if (this.hasFocus) {
        controller.selection = TextSelection(
          baseOffset: 0,
          extentOffset: controller.text.length,
        );
      }
    });
  }

  void doOnFocus(VoidCallback voidCallback) {
    this.addListener(() {
      if (this.hasFocus) {
        voidCallback();
      }
    });
  }

  void doOnFocusLost(VoidCallback voidCallback) {
    this.addListener(() {
      if (!this.hasFocus) {
        voidCallback();
      }
    });
  }
}

extension StringNumberUtilities on String {
  static const String _percentage = '%';
  static const double _precision = 10000;

  String toPercentage({
    bool showPercentage = true,
    int fractionDigits = 0,
  }) {
    num result = ((num.tryParse(this.removePercentage()) ?? 0) * 100);
    String resultAsString = result.toStringAsFixed(fractionDigits);
    return showPercentage
        ? resultAsString.removePercentage().addPercentage()
        : resultAsString.removePercentage();
  }

  String fromPercentage({bool round = false}) {
    String result = this.removePercentage();
    result = result.replaceCommaWithPoint();
    num resultNumber = num.tryParse(result) ?? 0;
    if (round) {
      resultNumber = resultNumber.roundToDouble();
    }
    return (resultNumber / 100).roundTo(_precision).toString();
  }

  String removeThousandSeparatorSpaces() {
    return this.replaceAll(' ', '');
  }

  String addThousandSeparatorSpaces() {
    var subStrings = <String>[];
    var restString = this;
    while (restString.length > 3) {
      subStrings.add(
        ' ${restString.substring(restString.length - 3, restString.length)}',
      );
      restString = restString.substring(0, restString.length - 3);
    }
    subStrings.add(restString);
    subStrings = subStrings.reversed.toList();
    var resultString = '';
    for (var string in subStrings) {
      resultString += string;
    }
    return resultString;
  }

  String removePercentage() {
    return this.replaceFirst(_percentage, '').replaceAll(' ', '');
  }

  String addPercentage() => this.removePercentage() + ' $_percentage';

  String replaceCommaWithPoint() {
    return this.replaceAll(',', '.');
  }

  String dropDecimals() {
    return (num.tryParse(this.replaceCommaWithPoint()) ?? 0).round().toString();
  }
}

extension on num {
  num roundTo(double precision) => (this * precision).round() / precision;
}

extension PppIconUtilities on PppIcons {
  static IconData getIconDataFor(int codePoint) {
    return IconData(
      codePoint,
      fontFamily: kPppIconsFontFamily,
    );
  }
}

extension AnimationControllerX on AnimationController {
  void repeatEx({required int times}) {
    var count = 0;
    addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (++count <= times) {
          reverse();
        }
      } else if (status == AnimationStatus.dismissed && count < times) {
        forward();
      }
    });
  }
}
