import 'package:flutter_test/flutter_test.dart';
import 'package:ppp/ui/common/value_holders.dart';

void main() {
  // final svh = LabeledStringList(label: 'label', strings: ['0', '1']);
  // bool listenerFired = false;
  //
  // test('listener on label change', () async {
  //   svh.addListener(() => listenerFired = true);
  //   svh.label = 'anotherLabel';
  //   expect(listenerFired, true);
  // });
  //
  // test('listener on values switch', () async {
  //   listenerFired = false;
  //   svh.values = ['5', '6'];
  //   expect(listenerFired, true);
  // });
  //
  // test('listener on single value change', () async {
  //   listenerFired = false;
  //   svh.setValueAt(0, '1');
  //   expect(listenerFired, true);
  // });
  //
  // test('listener on value removal', () async {
  //   listenerFired = false;
  //   svh.removeValueAt(0);
  //   expect(listenerFired, true);
  // });
  //
  // test('listener on value addition', () async {
  //   listenerFired = false;
  //   svh.addValue('7.0');
  //   expect(listenerFired, true);
  // });
  //
  // test('conversions', () async {
  //   // String -> num
  //   final nvh = svh.toLabeledNumberList();
  //   expect(nvh.values.first is num, true);
  //   expect(nvh.values.first is int, true);
  //   expect(nvh.values.last is double, true);
  //   // num -> String
  //   final svh2 = nvh.toLabeledStringList();
  //   expect(svh2.values.first.runtimeType, String);
  // });
  //
  // test('parsing error results in 0', () async {
  //   svh.addValue('not parsable');
  //   final nvh = svh.toLabeledNumberList();
  //   expect(nvh.values.last, 0);
  // });
}
