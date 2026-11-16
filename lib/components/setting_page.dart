import 'package:flutter/material.dart';

import '../adaptive/mobile/components/setting_page.dart' as mobile;
import '../adaptive/tv/components/setting_page.dart' as tv;
import '../constants.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key, this.title, required this.child, this.actions, this.floatingActionButton})
    : children = null;

  const SettingPage.list({super.key, this.title, required this.children, this.actions, this.floatingActionButton})
    : child = null;

  final Widget? title;
  final Widget? child;
  final List<Widget>? children;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  @override
  Widget build(BuildContext context) {
    assert(child != null || children != null);
    return kIsTV
        ? tv.SettingPage(
            key: key,
            title: title,
            child: child,
            children: children,
            actions: actions,
            floatingActionButton: floatingActionButton,
          )
        : mobile.SettingPage(
            key: key,
            title: title,
            child: child,
            children: children,
            actions: actions,
            floatingActionButton: floatingActionButton,
          );
  }
}
