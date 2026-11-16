import 'package:flutter/material.dart';

import '../adaptive/mobile/components/edit_page.dart' as mobile;
import '../adaptive/tv/components/edit_page.dart' as tv;
import '../constants.dart';

class EditPage extends StatelessWidget {
  const EditPage({
    super.key,
    this.title,
    this.bottom,
    required this.child,
    this.onConfirmButtonPressed,
    this.onResetButtonPressed,
    this.useAssistance,
  });

  final Widget? title;
  final PreferredSizeWidget? bottom;
  final Widget child;
  final VoidCallback? onConfirmButtonPressed;
  final VoidCallback? onResetButtonPressed;
  final bool? useAssistance;

  @override
  Widget build(BuildContext context) {
    return kIsTV
        ? tv.EditPage(
            key: key,
            title: title,
            bottom: bottom,
            onConfirmButtonPressed: onConfirmButtonPressed,
            onResetButtonPressed: onResetButtonPressed,
            useAssistance: useAssistance,
            child: child,
          )
        : mobile.EditPage(
            key: key,
            title: title,
            bottom: bottom,
            onConfirmButtonPressed: onConfirmButtonPressed,
            onResetButtonPressed: onResetButtonPressed,
            useAssistance: useAssistance,
            child: child,
          );
  }
}
