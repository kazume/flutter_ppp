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

extension StringUtilities on String {
  static const String _percentage = '%';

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

  String fromPercentage() {
    String result = this.removePercentage();
    return ((num.tryParse(result) ?? 0).round() / 100).toString();
  }

  String removePercentage() {
    return this.replaceFirst(_percentage, '').replaceAll(' ', '');
  }

  String addPercentage() => this.removePercentage() + ' $_percentage';

  String dropDecimals() {
    return (num.tryParse(this) ?? 0).round().toString();
  }
}

extension PppIconUtilities on PppIcons {
  static IconData getIconDataFor(int codePoint) {
    return IconData(
      codePoint,
      fontFamily: kPppIconsFontFamily,
    );
  }
}
