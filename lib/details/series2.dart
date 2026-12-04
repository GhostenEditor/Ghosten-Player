import 'package:flutter/material.dart';

import '../adaptive/tv/details/series2.dart' as tv;
import '../constants.dart';

class Series2Page extends StatelessWidget {
  const Series2Page({super.key});

  @override
  Widget build(BuildContext context) {
    return kIsTV ? const tv.Series2Page() : const SizedBox();
  }
}
