import 'package:flutter/material.dart';

import '../adaptive/mobile/details/season.dart' as mobile;
import '../adaptive/tv/details/season.dart' as tv;
import '../constants.dart';

class SeasonPage extends StatelessWidget {
  const SeasonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return kIsTV ? const tv.SeasonPage() : const mobile.SeasonPage();
  }
}
