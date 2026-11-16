import 'package:flutter/material.dart';
import 'package:video_player/player.dart';

import '../adaptive/mobile/player/player_controls.dart' as mobile;
import '../adaptive/tv/player/player_controls.dart' as tv;
import '../constants.dart';

class PlayerControls extends StatelessWidget {
  const PlayerControls({super.key, required this.controller});

  final PlayerController controller;

  @override
  Widget build(BuildContext context) {
    return kIsTV
        ? tv.PlayerControls(key: key, controller: controller)
        : mobile.PlayerControls(key: key, controller: controller);
  }
}
