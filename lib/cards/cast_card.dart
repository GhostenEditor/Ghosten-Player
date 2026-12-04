import 'package:api/api.dart';
import 'package:flutter/material.dart';

import '../components/components.dart';
import '../l10n/app_localizations.dart';
import '../models/models.dart';
import '../utils/utils.dart';
import 'media_card.dart';

class CastCard extends MediaCard<MediaCast> {
  const CastCard({super.key, required super.item, super.size, super.onTap});

  @override
  Widget build(BuildContext context) {
    return ImageCard(
      src: item.profile,
      width: size?.width,
      height: size?.height,
      placeholder: Icon(item.gender == 1 ? Icons.person_2_rounded : Icons.person_rounded, size: 50),
      title: Text(item.name),
      subtitle: Text.rich(
        maxLines: 3,
        TextSpan(
          children: [
            if (item.role != null) TextSpan(text: item.role),
            if (item.episodeCount != null) const WidgetSpan(child: SizedBox(width: 4)),
            if (item.episodeCount != null)
              TextSpan(text: AppLocalizations.of(context)!.episodeCount(item.episodeCount!)),
          ],
        ),
      ),
      onTap: () => context.pushNamed(
        .media,
        arguments: MediaListData(
          query: MediaSearchQuery(mediaCast: [item.id]),
          type: FuzzySearchType.series,
        ),
      ),
    );
  }
}
