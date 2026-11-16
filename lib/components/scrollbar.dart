import 'package:flutter/material.dart' as m;
import 'package:flutter/material.dart' hide Scrollbar;

import '../constants.dart';

class Scrollbar extends StatelessWidget {
  const Scrollbar({super.key, required this.child, this.controller, this.interactive});

  final Widget child;
  final ScrollController? controller;
  final bool? interactive;

  @override
  Widget build(BuildContext context) {
    return kIsTV ? child : m.Scrollbar(controller: controller, interactive: interactive, child: child);
  }
}
