import 'package:api/api.dart';
import 'package:flutter/material.dart';

import '../constants.dart';
import '../l10n/app_localizations.dart';
import '../utils/utils.dart';

class MovieSubtitle extends StatelessWidget {
  const MovieSubtitle({super.key, required this.item, this.style, this.iconSize});

  final Movie item;
  final TextStyle? style;
  final double? iconSize;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;
    return Text.rich(
      overflow: .ellipsis,
      style: style,
      TextSpan(
        children: [
          WidgetSpan(
            alignment: .middle,
            child: Padding(
              padding: const EdgeInsets.only(right: 4),
              child: Icon(Icons.calendar_month_rounded, size: iconSize, color: style?.color),
            ),
          ),
          TextSpan(text: item.releaseDate?.format() ?? localizations.tagUnknown),
          const TextSpan(text: dotSeparator),
          WidgetSpan(
            child: Padding(
              padding: const EdgeInsets.only(right: 2),
              child: Icon(Icons.star, color: Theme.of(context).colorScheme.primary, size: iconSize),
            ),
          ),
          TextSpan(text: item.voteAverage?.toStringAsFixed(1) ?? localizations.tagUnknown),
          const TextSpan(text: dotSeparator),
          TextSpan(text: localizations.seriesStatus(item.status.name)),
          if (item.duration != null) ...[
            const TextSpan(text: dotSeparator),
            WidgetSpan(
              alignment: .middle,
              child: Icon(Icons.access_time_rounded, size: iconSize, color: style?.color),
            ),
            const WidgetSpan(child: SizedBox(width: 4)),
            TextSpan(text: item.duration!.toDisplay()),
          ],
        ],
      ),
    );
  }
}
