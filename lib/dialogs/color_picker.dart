import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

import '../components/components.dart';

class ColorPickerDialog extends StatefulWidget {
  const ColorPickerDialog({super.key, required this.color, required this.title});

  final Color color;
  final String title;

  @override
  State<ColorPickerDialog> createState() => _ColorPickerDialogState();
}

class _ColorPickerDialogState extends State<ColorPickerDialog> {
  late Color color = widget.color;

  @override
  Widget build(BuildContext context) {
    return EditPage(
      title: Text(widget.title),
      onConfirmButtonPressed: () => Navigator.of(context).pop(color),
      child: ColorPicker(pickerColor: color, paletteType: PaletteType.hsl, onColorChanged: (c) => color = c),
    );
  }
}
