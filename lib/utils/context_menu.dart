import 'dart:math';

import 'package:flutter/material.dart' hide ListTile;

import '../components/list_tile.dart';

extension ContextMenuExtension on BuildContext {
  Future<T?> showContextMenu<T>(List<Widget> items) {
    if (items.isEmpty) {
      return Future.value();
    }
    return showModalBottomSheet<T>(
      context: this,
      showDragHandle: true,
      useSafeArea: true,
      useRootNavigator: true,
      isScrollControlled: true,
      builder: (context) => _ContextMenu(items: items),
    );
    // final button = findRenderObject()! as RenderBox;
    // final overlay = Navigator.of(this).overlay!.context.findRenderObject()! as RenderBox;
    // final position = RelativeRect.fromRect(
    //   Rect.fromPoints(
    //     button.localToGlobal(Offset.zero, ancestor: overlay),
    //     button.localToGlobal(button.size.bottomRight(Offset.zero) + Offset.zero, ancestor: overlay),
    //   ),
    //   Offset.zero & overlay.size,
    // );
    // return showMenu(context: this, position: position, items: items);
  }
}

class _ContextMenu extends StatefulWidget {
  const _ContextMenu({required this.items});

  final List<Widget> items;

  @override
  State<_ContextMenu> createState() => _ContextMenuState();
}

class _ContextMenuState extends State<_ContextMenu> {
  final _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListTileTheme(
      dense: true,
      child: Scrollbar(
        controller: _controller,
        child: ListView(
          controller: _controller,
          physics: const RangeMaintainingScrollPhysics(),
          padding: EdgeInsets.only(bottom: max(MediaQuery.of(context).padding.bottom, 16)),
          shrinkWrap: true,
          children: widget.items
              .map(
                (item) => switch (item) {
                  final ListTile item => ListTile(
                    title: item.title,
                    subtitle: item.subtitle,
                    leading: item.leading,
                    selected: item.selected,
                    enabled: item.enabled,
                    onTap: item.onTap != null
                        ? () {
                            Navigator.of(context).pop();
                            item.onTap?.call();
                          }
                        : null,
                  ),
                  _ => item,
                },
              )
              .toList(),
        ),
      ),
    );
  }
}
