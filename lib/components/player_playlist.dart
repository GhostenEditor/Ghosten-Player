import 'dart:math';

import 'package:flutter/material.dart' hide Scrollbar;
import 'package:video_player/player.dart';

import '../extensions/extensions.dart';
import 'image_card.dart';
import 'playing_icon.dart';
import 'scrollbar.dart';

class PlayerPlaylist extends StatefulWidget {
  const PlayerPlaylist({super.key, required this.onTap, this.activeIndex, required this.playlist});

  final ValueChanged<int> onTap;
  final int? activeIndex;
  final List<PlaylistItem> playlist;

  @override
  State<PlayerPlaylist> createState() => _PlayerPlaylistState();
}

class _PlayerPlaylistState extends State<PlayerPlaylist> {
  late final _controller = ScrollController(
    initialScrollOffset: min(
      (widget.activeIndex ?? 0) * 216,
      max(widget.playlist.length * 216 - MediaQuery.sizeOf(context).width + 64, 0),
    ),
  );

  @override
  void didUpdateWidget(covariant PlayerPlaylist oldWidget) {
    final int? index = widget.activeIndex;
    if (index != oldWidget.activeIndex && index != null && index >= 0 && index < widget.playlist.length) {
      final double offset = min(_controller.position.maxScrollExtent, index * (200.0 + 12));
      _controller.animateTo(offset, duration: const Duration(milliseconds: 400), curve: Curves.easeOut);
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppTheme theme = Theme.of(context).extension<AppTheme>()!;
    return Scrollbar(
      controller: _controller,
      child: ListView.builder(
        controller: _controller,
        scrollDirection: Axis.horizontal,
        padding: theme.horizontalListTheme.padding,
        itemCount: widget.playlist.length,
        itemExtent: 216,
        itemBuilder: (context, index) {
          final PlaylistItem item = widget.playlist[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: ImageCard(
              src: item.poster,
              width: 200,
              height: 112,
              title: item.title != null ? Text(item.title!) : null,
              subtitle: item.description != null ? Text(item.description!) : null,
              floating: index == widget.activeIndex
                  ? Positioned(right: 8, top: 8, child: PlayingIcon(color: Theme.of(context).colorScheme.primary))
                  : null,
              autofocus: index == widget.activeIndex,
              onTap: () => widget.onTap(index),
            ),
          );
        },
      ),
    );
  }
}
