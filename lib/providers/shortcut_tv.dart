import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kPrefix = 'shortcut.tv';
const _kMenu = '$_kPrefix.menu';
const _kPreviousChannel = '$_kPrefix.previousChannel';
const _kNextChannel = '$_kPrefix.nextChannel';
const _kSwitchLinePanel = '$_kPrefix.switchLinePanel';
const _kChannelsPanel = '$_kPrefix.channelsPanel';

class ShortcutTV extends ChangeNotifier {
  ShortcutTV(this.prefs)
    : menu = LogicalKeyboardKey(prefs.getInt(_kMenu) ?? LogicalKeyboardKey.contextMenu.keyId),
      previousChannel = LogicalKeyboardKey(prefs.getInt(_kPreviousChannel) ?? LogicalKeyboardKey.arrowDown.keyId),
      nextChannel = LogicalKeyboardKey(prefs.getInt(_kNextChannel) ?? LogicalKeyboardKey.arrowUp.keyId),
      switchLinePanel = LogicalKeyboardKey(prefs.getInt(_kSwitchLinePanel) ?? LogicalKeyboardKey.arrowRight.keyId),
      channelsPanel = LogicalKeyboardKey(prefs.getInt(_kChannelsPanel) ?? LogicalKeyboardKey.arrowLeft.keyId);

  SharedPreferences prefs;
  LogicalKeyboardKey menu;
  LogicalKeyboardKey previousChannel;
  LogicalKeyboardKey nextChannel;
  LogicalKeyboardKey switchLinePanel;
  LogicalKeyboardKey channelsPanel;

  void setMenu(LogicalKeyboardKey k) {
    menu = k;
    notifyListeners();
    prefs.setInt(_kMenu, menu.keyId);
  }

  void setPreviousChannel(LogicalKeyboardKey k) {
    previousChannel = k;
    notifyListeners();
    prefs.setInt(_kPreviousChannel, previousChannel.keyId);
  }

  void setNextChannel(LogicalKeyboardKey k) {
    nextChannel = k;
    notifyListeners();
    prefs.setInt(_kNextChannel, nextChannel.keyId);
  }

  void setSwitchLinePanel(LogicalKeyboardKey k) {
    switchLinePanel = k;
    notifyListeners();
    prefs.setInt(_kSwitchLinePanel, switchLinePanel.keyId);
  }

  void setChannelsPanel(LogicalKeyboardKey k) {
    channelsPanel = k;
    notifyListeners();
    prefs.setInt(_kChannelsPanel, channelsPanel.keyId);
  }
}
