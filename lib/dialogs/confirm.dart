import 'package:flutter/material.dart';

import '../adaptive/mobile/dialogs/confirm.dart' as mobile;
import '../adaptive/tv/dialogs/confirm.dart' as tv;
import '../constants.dart';

class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({super.key, required this.title, this.description});

  final String title;
  final String? description;

  @override
  Widget build(BuildContext context) {
    return kIsTV
        ? tv.ConfirmDialog(key: key, title: title, description: description)
        : mobile.ConfirmDialog(key: key, title: title, description: description);
  }
}
