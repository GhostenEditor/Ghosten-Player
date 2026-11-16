import 'package:flutter/material.dart';

import '../adaptive/mobile/components/menu_list_tile.dart' as mobile;
import '../adaptive/tv/components/menu_list_tile.dart' as tv;
import '../constants.dart';

class MenuListTile<T> extends StatelessWidget {
  const MenuListTile({
    super.key,
    this.leading,
    this.title,
    this.subtitle,
    this.trailing,
    required this.onSelected,
    required this.itemBuilder,
    this.initialValue,
  });

  final T? initialValue;
  final Widget? title;
  final Widget? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final PopupMenuItemSelected<T> onSelected;
  final PopupMenuItemBuilder<T> itemBuilder;

  @override
  Widget build(BuildContext context) {
    return kIsTV
        ? tv.MenuListTile(
            key: key,
            initialValue: initialValue,
            leading: leading,
            title: title,
            subtitle: subtitle,
            trailing: trailing,
            onSelected: onSelected,
            itemBuilder: itemBuilder,
          )
        : mobile.MenuListTile(
            key: key,
            initialValue: initialValue,
            leading: leading,
            title: title,
            subtitle: subtitle,
            trailing: trailing,
            onSelected: onSelected,
            itemBuilder: itemBuilder,
          );
  }
}
