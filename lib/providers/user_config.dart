import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:scaled_app/scaled_app.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '/utils/utils.dart';

enum AutoUpdateFrequency {
  always,
  everyday,
  everyWeek,
  never;

  static AutoUpdateFrequency fromString(String? str) {
    return AutoUpdateFrequency.values.firstWhere(
      (element) => element.name == str,
      orElse: () => AutoUpdateFrequency.everyday,
    );
  }
}

extension FromString on ThemeMode {
  static ThemeMode fromString(String? str) {
    return ThemeMode.values.firstWhere((element) => element.name == str, orElse: () => ThemeMode.system);
  }
}

const _kPrefix = 'system';
const _kLanguage = '$_kPrefix.language';
const _kThemeMode = '$_kPrefix.themeMode';
const _kThemeColor = '$_kPrefix.themeColor';
const _kAutoUpdateFrequency = '$_kPrefix.autoUpdateFrequency';
const _kLastCheckUpdateTime = '$_kPrefix.lastCheckUpdateTime';
const _kUpdatePrerelease = '$_kPrefix.updatePrerelease';
const _kDisplayScale = '$_kPrefix.displayScale';
const _kShowPerformanceOverlay = '$_kPrefix.showPerformanceOverlay';

class UserConfig extends ChangeNotifier {
  UserConfig(this.prefs)
    : language = SupportedLanguages.fromString(prefs.getString(_kLanguage)),
      themeMode = FromString.fromString(prefs.getString(_kThemeMode)),
      themeColor = prefs.getInt(_kThemeColor) ?? 0xFFFFFFFF,
      autoUpdateFrequency = AutoUpdateFrequency.fromString(prefs.getString(_kAutoUpdateFrequency)),
      lastCheckUpdateTime = DateTime.tryParse(prefs.getString(_kLastCheckUpdateTime) ?? ''),
      updatePrerelease = prefs.getBool(_kUpdatePrerelease) ?? false,
      githubProxy = /*prefs.getString('system.githubProxy') ??*/ '',
      displayScale = prefs.getDouble(_kDisplayScale) ?? 1,
      showPerformanceOverlay = prefs.getBool(_kShowPerformanceOverlay) ?? false;
  final SharedPreferences prefs;
  SupportedLanguages language;
  ThemeMode themeMode;
  int themeColor;
  AutoUpdateFrequency autoUpdateFrequency;
  bool updatePrerelease;
  String githubProxy;
  DateTime? lastCheckUpdateTime;

  double displayScale;
  bool showPerformanceOverlay;

  void setAutoUpdate(AutoUpdateFrequency f) {
    autoUpdateFrequency = f;
    prefs.setString(_kAutoUpdateFrequency, autoUpdateFrequency.name);
  }

  // void setGithubProxy(String proxy) {
  //   githubProxy = proxy;
  //   prefs.setString('system.githubProxy', githubProxy);
  // }

  void setUpdatePrerelease(bool f) {
    updatePrerelease = f;
    prefs.setBool(_kUpdatePrerelease, updatePrerelease);
  }

  void setTheme(ThemeMode themeMode) {
    this.themeMode = themeMode;
    notifyListeners();
    prefs.setString(_kThemeMode, themeMode.name);
  }

  void setThemeColor(int themeColor) {
    this.themeColor = themeColor;
    notifyListeners();
    prefs.setInt(_kThemeColor, themeColor);
  }

  void setLanguage(SupportedLanguages language) {
    this.language = language;
    notifyListeners();
    prefs.setString(_kLanguage, language.name);
  }

  void setDisplayScale(double s) {
    if (displayScale != s) {
      displayScale = s;
      ScaledWidgetsFlutterBinding.instance.scaleFactor = (deviceSize) => displayScale;
      prefs.setDouble(_kDisplayScale, displayScale);
    }
  }

  void setShowPerformanceOverlay(bool showPerformanceOverlay) {
    this.showPerformanceOverlay = showPerformanceOverlay;
    notifyListeners();
    prefs.setBool(_kShowPerformanceOverlay, showPerformanceOverlay);
  }

  bool shouldCheckUpdate() {
    final now = DateTime.now();
    switch (autoUpdateFrequency) {
      case AutoUpdateFrequency.always:
        lastCheckUpdateTime = now;
        return true;
      case AutoUpdateFrequency.everyday:
        if (lastCheckUpdateTime == null || lastCheckUpdateTime!.add(const Duration(days: 1)) <= now) {
          lastCheckUpdateTime = now;
          prefs.setString(_kLastCheckUpdateTime, lastCheckUpdateTime!.toString());
          return true;
        } else {
          return false;
        }
      case AutoUpdateFrequency.everyWeek:
        if (lastCheckUpdateTime == null || lastCheckUpdateTime!.add(const Duration(days: 7)) <= now) {
          lastCheckUpdateTime = now;
          prefs.setString(_kLastCheckUpdateTime, lastCheckUpdateTime!.toString());
          return true;
        } else {
          return false;
        }
      case AutoUpdateFrequency.never:
        return false;
    }
  }

  Locale? get locale {
    return switch (language) {
      SupportedLanguages.zhCn => const Locale('zh', 'CN'),
      SupportedLanguages.enUs => const Locale('en', 'US'),
      SupportedLanguages.auto => null,
    };
  }
}
