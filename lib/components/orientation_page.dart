import 'package:flutter/material.dart';

import '../adaptive/mobile/components/orientation_page.dart' as mobile;
import '../adaptive/tv/components/orientation_page.dart' as tv;
import '../constants.dart';

class OrientationPage extends StatelessWidget {
  const OrientationPage({
    super.key,
    required this.section1,
    this.section2,
    this.title,
    this.actions,
    this.autoScroll = false,
  });

  final Widget? section1;
  final Widget? section2;
  final Widget? title;
  final List<Widget>? actions;
  final bool autoScroll;

  @override
  Widget build(BuildContext context) {
    return kIsTV
        ? tv.OrientationPage(
            key: key,
            section1: section1,
            section2: section2,
            title: title,
            actions: actions,
            autoScroll: autoScroll,
          )
        : mobile.OrientationPage(
            key: key,
            section1: section1,
            section2: section2,
            title: title,
            actions: actions,
            autoScroll: autoScroll,
          );
  }
}
