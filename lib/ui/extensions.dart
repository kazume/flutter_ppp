import 'package:flutter/material.dart';
import 'package:ppp/app/ppp_icons.dart';
import 'package:ppp/data/model/slides/personas_slide.dart';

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
    if (shouldClipIfNonDecimal) {
      if (result.truncate() == result) {
        resultString = result.toInt().toString();
      } else {
        resultString = result.toStringAsFixed(fractionDigits);
      }
    }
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

  String dropDecimalsIfZero([int fractionDigits = 2]) {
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
  static const kPppIconsFontFamily = 'PppIcons';

  static IconData getIconDataFor(int codePoint) {
    return IconData(
      codePoint,
      fontFamily: kPppIconsFontFamily,
    );
  }
}

// TODO: remove if unique ID exists
extension PersonaUtitilties on Persona {
  int getId() {
    return this.avatarCodePoint;
  }
}
