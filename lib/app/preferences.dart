import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _KEY_ONBOARDING_COMPLETE = 'at.iservice.preference.key.onboarding_complete';
const _KEY_BUILD_NUMBER = 'at.iservice.preference.key.build_number';

class Preferences {
  // singleton instance
  static Preferences _instance = Preferences._();


  Preferences._();

  factory Preferences() {
    return _instance;
  }


  Future<void> setOnboardingComplete(bool complete) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool(_KEY_ONBOARDING_COMPLETE, complete);
  }

  Future<bool> getOnboardingComplete() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_KEY_ONBOARDING_COMPLETE) ?? false;
  }

  Future<int> getPreviousLaunchBuildNumber() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_KEY_BUILD_NUMBER) ?? 0;
  }

  Future<void> setPreviousLaunchBuildNumber(int buildNumber) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt(_KEY_BUILD_NUMBER, buildNumber);
  }

  Future<String> osVersion() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return 'Android API ${androidInfo.version.sdkInt.toString()}';
    }
    if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return '${iosInfo.systemVersion}';
    }
    return 'not iOS or Android';
  }

  Future<String> deviceModel() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return '${androidInfo.model}';
    }
    if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return '${iosInfo.utsname.machine}';
    }
    return 'not iOS or Android';
  }

  Future<PackageInfo> packageInfo() {
    return PackageInfo.fromPlatform();
  }
}