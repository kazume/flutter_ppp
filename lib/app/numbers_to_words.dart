import 'package:flutter/cupertino.dart';
import 'package:ppp/app/i18n.dart';

class NumbersToWords {
  NumbersToWords._();

  static String getString(BuildContext context, int number) {
    switch (number) {
      case 0:
        return I18n.of(context)!.cardinality0;
      case 1:
        return I18n.of(context)!.cardinality1;
      case 2:
        return I18n.of(context)!.cardinality2;
      case 3:
        return I18n.of(context)!.cardinality3;
      case 4:
        return I18n.of(context)!.cardinality4;
      case 5:
        return I18n.of(context)!.cardinality5;
      case 6:
        return I18n.of(context)!.cardinality6;
      case 7:
        return I18n.of(context)!.cardinality7;
      case 8:
        return I18n.of(context)!.cardinality8;
      case 9:
        return I18n.of(context)!.cardinality9;
      case 10:
        return I18n.of(context)!.cardinality10;
      default:
        return '$number';
    }
  }
}
