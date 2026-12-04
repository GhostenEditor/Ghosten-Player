import 'package:flutter/material.dart';

import '../adaptive/tv/player/live_player.dart' as tv;
import '../constants.dart';
import '../models/models.dart';
import 'singleton_player.dart';

class LivePlayerPage extends StatelessWidget {
  const LivePlayerPage({super.key, required this.data});

  final PlaylistData data;

  @override
  Widget build(BuildContext context) {
    return kIsTV ? tv.LivePlayerPage(key: key, data: data) : SingletonPlayer(key: key, data: data);
  }
}
