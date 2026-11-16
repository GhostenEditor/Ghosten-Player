import 'package:flutter/material.dart';

import '../adaptive/mobile/details/series.dart' as mobile;
import '../adaptive/tv/details/series.dart' as tv;
import '../constants.dart';

class SeriesPage extends StatelessWidget {
  const SeriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return kIsTV ? const tv.SeriesPage() : const mobile.SeriesPage();
  }
}
