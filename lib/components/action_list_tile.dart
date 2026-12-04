import 'package:flutter/material.dart';

import '../adaptive/mobile/components/action_list_tile.dart' as mobile;
import '../adaptive/tv/components/action_list_tile.dart' as tv;
import '../constants.dart';
import '../menus/abstract.dart';

enum ActionSide { start, end }

class ActionListTile extends StatelessWidget {
  const ActionListTile({
    super.key,
    required this.title,
    this.autofocus = false,
    this.selected = false,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.actionSide = .end,
    required this.actions,
  });

  final bool autofocus;
  final bool selected;
  final Widget? title;
  final Widget? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final GestureTapCallback? onTap;
  final ActionSide actionSide;
  final Menu actions;

  @override
  Widget build(BuildContext context) {
    return kIsTV
        ? tv.ActionListTile(
            key: key,
            title: title,
            autofocus: autofocus,
            selected: selected,
            subtitle: subtitle,
            leading: leading,
            trailing: trailing,
            onTap: onTap,
            actionSide: actionSide,
            actions: actions,
          )
        : mobile.ActionListTile(
            key: key,
            title: title,
            autofocus: autofocus,
            selected: selected,
            subtitle: subtitle,
            leading: leading,
            trailing: trailing,
            onTap: onTap,
            actionSide: actionSide,
            actions: actions,
          );
  }
}
