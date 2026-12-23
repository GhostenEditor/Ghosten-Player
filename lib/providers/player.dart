import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:video_player/player.dart';

import 'user_config.dart';

const _kPrefix = 'playerConfig';
const _kMedia3Prefix = 'media3';
const _kMpvPrefix = 'mpv';
const _kAutoPip = '$_kPrefix.autoPip';
const _kPlayerType = '$_kPrefix.playerType';
const _kThemeMode = '$_kPrefix.themeMode';
const _kAutoForceLandscape = '$_kPrefix.autoForceLandscape';
const _kFastForwardSpeed = '$_kPrefix.fastForwardSpeed';
const _kShowThumbnails = '$_kPrefix.showThumbnails';
const _kSubtitleSettings = '$_kPrefix.subtitleSettings';
const _kShowLiteProgressbar = '$_kPrefix.showLiteProgressbar';
const _kPreferredSubtitleLanguage = '$_kPrefix.preferredSubtitleLanguage';
const _kPreferredAudioLanguage = '$_kPrefix.preferredAudioLanguage';
const _kExtensionRendererMode = '$_kPrefix.$_kMedia3Prefix.extensionRendererMode';
const _kEnableDecoderFallback = '$_kPrefix.$_kMedia3Prefix.enableDecoderFallback';
const _kUseLibAss = '$_kPrefix.$_kMedia3Prefix.useLibAss';
const _kMpvVersion = '$_kPrefix.$_kMpvPrefix.version';
const _kHwdec = '$_kPrefix.$_kMpvPrefix.hwdec';

class PlayerConfig extends ChangeNotifier {
  PlayerConfig(this.prefs)
    : autoPip = prefs.getBool(_kAutoPip) ?? false,
      playerType = PlayerType.fromString(prefs.getString(_kPlayerType)),
      themeMode = FromString.fromString(prefs.getString(_kThemeMode)),
      autoForceLandscape = prefs.getBool(_kAutoForceLandscape) ?? false,
      fastForwardSpeed = prefs.getInt(_kFastForwardSpeed) ?? 30,
      showThumbnails = prefs.getBool(_kShowThumbnails) ?? false,
      extensionRendererMode = prefs.getInt(_kExtensionRendererMode) ?? 1,
      enableDecoderFallback = prefs.getBool(_kEnableDecoderFallback) ?? false,
      useLibAss = prefs.getBool(_kUseLibAss) ?? true,
      mpvVersion = prefs.getString(_kMpvVersion),
      hwdec = prefs.getBool(_kHwdec) ?? true,
      subtitleSettings =
          prefs.getString(_kSubtitleSettings)?.split(',').map(int.parse).toList() ??
          [0xFFFFFFFF, 0xFF000000, 0, 0, 0xFFFFFFFF],
      showLiteProgressbar = prefs.getBool(_kShowLiteProgressbar) ?? false,
      preferredSubtitleLanguage = prefs.getString(_kPreferredSubtitleLanguage),
      preferredAudioLanguage = prefs.getString(_kPreferredAudioLanguage);
  final SharedPreferences prefs;
  int extensionRendererMode;
  int fastForwardSpeed;
  bool enableDecoderFallback;
  bool useLibAss;
  bool showThumbnails;
  List<int> subtitleSettings;
  bool showLiteProgressbar;
  bool autoForceLandscape;
  bool autoPip;
  PlayerType playerType;
  String? mpvVersion;
  ThemeMode themeMode;
  String? preferredSubtitleLanguage;
  String? preferredAudioLanguage;
  bool hwdec;

  Map<String, dynamic> get playerConfiguration => switch (playerType) {
    PlayerType.media3 => {
      'extensionRendererMode': extensionRendererMode,
      'enableDecoderFallback': enableDecoderFallback,
      'useLibAss': useLibAss,
    },
    PlayerType.mpv => {'version': mpvVersion, 'hwdec': hwdec},
  };

  void setFastForwardSpeed(int speed) {
    fastForwardSpeed = speed;
    notifyListeners();
    prefs.setInt(_kFastForwardSpeed, speed);
  }

  void setShowThumbnails(bool show) {
    showThumbnails = show;
    notifyListeners();
    prefs.setBool(_kShowThumbnails, show);
  }

  void setSubtitleSettings(List<int> settings) {
    subtitleSettings = settings;
    notifyListeners();
    prefs.setString(_kSubtitleSettings, settings.join(','));
  }

  void setShowLiteProgressbar(bool show) {
    showLiteProgressbar = show;
    notifyListeners();
    prefs.setBool(_kShowLiteProgressbar, show);
  }

  void setPlayerType(PlayerType playerType) {
    this.playerType = playerType;
    notifyListeners();
    prefs.setString(_kPlayerType, playerType.name);
  }

  void setAutoForceLandscape(bool a) {
    autoForceLandscape = a;
    notifyListeners();
    prefs.setBool(_kAutoForceLandscape, autoForceLandscape);
  }

  void setAutoPip(bool a) {
    autoPip = a;
    notifyListeners();
    prefs.setBool(_kAutoPip, autoPip);
  }

  void setTheme(ThemeMode themeMode) {
    this.themeMode = themeMode;
    notifyListeners();
    prefs.setString(_kThemeMode, themeMode.name);
  }

  void setPreferredSubtitleLanguage(String? language) {
    preferredSubtitleLanguage = language;
    notifyListeners();
    if (language != null) {
      prefs.setString(_kPreferredSubtitleLanguage, language);
    } else {
      prefs.remove(_kPreferredSubtitleLanguage);
    }
  }

  void setPreferredAudioLanguage(String? language) {
    preferredAudioLanguage = language;
    notifyListeners();
    if (language != null) {
      prefs.setString(_kPreferredAudioLanguage, language);
    } else {
      prefs.remove(_kPreferredAudioLanguage);
    }
  }

  void setExtensionRendererMode(int mode) {
    extensionRendererMode = mode;
    notifyListeners();
    prefs.setInt(_kExtensionRendererMode, mode);
  }

  void setEnableDecoderFallback(bool enabled) {
    enableDecoderFallback = enabled;
    notifyListeners();
    prefs.setBool(_kEnableDecoderFallback, enabled);
  }

  void setUseLibAss(bool enabled) {
    useLibAss = enabled;
    notifyListeners();
    prefs.setBool(_kUseLibAss, enabled);
  }

  void setMpvVersion(String? mpvVersion) {
    this.mpvVersion = mpvVersion;
    notifyListeners();
    if (mpvVersion != null) {
      prefs.setString(_kMpvVersion, mpvVersion);
    } else {
      prefs.remove(_kMpvVersion);
    }
  }

  void setHwdec(bool enabled) {
    hwdec = enabled;
    notifyListeners();
    prefs.setBool(_kHwdec, enabled);
  }
}
