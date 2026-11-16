import 'package:flutter/material.dart' as m;
import 'package:flutter/material.dart' hide SwitchListTile;

import '../adaptive/tv/components/_fluid_focusable.dart';
import '../constants.dart';

class SwitchListTile extends StatefulWidget {
  const SwitchListTile({
    super.key,
    this.title,
    this.subtitle,
    this.autofocus = false,
    this.focusNode,
    this.onFocusChange,
    this.selected = false,
    required this.value,
    this.onChanged,
  });

  final Widget? title;
  final Widget? subtitle;
  final bool autofocus;
  final FocusNode? focusNode;
  final ValueChanged<bool>? onFocusChange;
  final bool selected;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  State<SwitchListTile> createState() => _SwitchListTileState();
}

class _SwitchListTileState extends State<SwitchListTile> {
  late final FocusNode _focusNode = widget.focusNode ?? FocusNode();

  @override
  void dispose() {
    super.dispose();
    if (widget.focusNode != null) {
      _focusNode.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final listTile = m.SwitchListTile(
      value: widget.value,
      autofocus: widget.autofocus,
      selected: widget.selected,
      focusNode: _focusNode,
      onFocusChange: widget.onFocusChange,
      title: widget.title,
      subtitle: widget.subtitle,
      onChanged: widget.onChanged,
    );
    return (kIsTV && widget.onChanged != null)
        ? FluidFocusable(focusNode: _focusNode, backgroundColor: Colors.transparent, child: listTile)
        : listTile;
  }
}
