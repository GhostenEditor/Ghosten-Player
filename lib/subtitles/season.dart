import 'package:api/api.dart';
import 'package:flutter/material.dart';

import '../constants.dart';
import '../l10n/app_localizations.dart';
import '../utils/utils.dart';

class SeasonSubtitle extends StatelessWidget {
  const SeasonSubtitle({super.key, required this.item, this.style, this.iconSize});

  final TVSeason item;
  final TextStyle? style;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;
    return Text.rich(
      overflow: TextOverflow.ellipsis,
      style: style,
      TextSpan(
        children: [
          TextSpan(text: localizations.seasonNumber(item.season)),
          const TextSpan(text: dotSeparator),
          if (item.episodeCount != null) ...[
            if (item.episodes.isNotEmpty) TextSpan(text: item.episodes.length.toString()),
            if (item.episodes.isNotEmpty) const TextSpan(text: ' / '),
            TextSpan(text: localizations.episodeCount(item.episodeCount!)),
          ] else
            TextSpan(text: localizations.episodeCount(item.episodes.length)),
          const TextSpan(text: dotSeparator),
          if (item.airDate != null) ...[
            WidgetSpan(
              alignment: .middle,
              child: Padding(
                padding: const EdgeInsets.only(right: 4),
                child: Icon(Icons.calendar_month_rounded, size: iconSize, color: style?.color),
              ),
            ),
            TextSpan(text: item.airDate?.format()),
          ],
        ],
      ),
    );
  }
}
