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

  String asPercentage([
    bool shouldClipIfNonDecimal = true,
    bool showPercentage = true,
    int fractionDigits = 2,
  ]) {
    num result = (num.tryParse(this) ?? 0) * 100;
    String resultString;
    resultString = result.round().toString();
    //if (shouldClipIfNonDecimal) {
    //  if (result.truncate() == result) {
    //    resultString = result.toInt().toString();
    //  } else {
    //    resultString = result.toStringAsFixed(fractionDigits);
    //  }
    //}
    return showPercentage ? resultString.addPercentage() : resultString;
  }

  String fromPercentage() {
    String resultString = this;
    if (resultString.contains(_percentage)) {
      resultString = resultString.removePercentage();
    }
    return ((num.tryParse(resultString) ?? 0.0) / 100).toString();
  }

  String removePercentage() {
    return this.replaceFirst(_percentage, '').replaceAll(' ', '');
  }

  String addPercentage() => this.removePercentage() + ' $_percentage';

  // TODO : get rid of comma vs decimal
  String dropDecimalsIfZero([int fractionDigits = 0]) {
    num result = (num.tryParse(this) ?? 0);
    String resultString;
    if (result.truncate() == result) {
      resultString = result.toInt().toString();
    } else {
      resultString = result.toStringAsFixed(fractionDigits);
    }
    return resultString;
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
