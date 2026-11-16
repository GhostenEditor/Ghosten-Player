import 'package:flutter/material.dart';
import 'package:video_player/player.dart';

import '../adaptive/mobile/components/player_subtitle_setting.dart' as mobile;
import '../adaptive/tv/components/player_subtitle_setting.dart' as tv;
import '../constants.dart';

class PlayerSubtitleSetting extends StatelessWidget {
  const PlayerSubtitleSetting({super.key, required this.subtitleSettings});

  final SubtitleSettings subtitleSettings;

  @override
  Widget build(BuildContext context) {
    return kIsTV
        ? tv.PlayerSubtitleSetting(key: key, subtitleSettings: subtitleSettings)
        : mobile.PlayerSubtitleSetting(key: key, subtitleSettings: subtitleSettings);
  }
}
