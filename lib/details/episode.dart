import 'package:flutter/material.dart';

import '../adaptive/mobile/details/episode.dart' as mobile;
import '../adaptive/tv/details/episode.dart' as tv;
import '../constants.dart';

class EpisodePage extends StatelessWidget {
  const EpisodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return kIsTV ? const tv.EpisodePage() : const mobile.EpisodePage();
  }
}
