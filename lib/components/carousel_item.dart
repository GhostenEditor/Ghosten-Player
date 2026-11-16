import 'package:api/api.dart';
import 'package:flutter/material.dart';

import '../adaptive/mobile/components/carousel_item.dart' as mobile;
import '../adaptive/tv/components/carousel_item.dart' as tv;
import '../constants.dart';

class CarouselItem extends StatelessWidget {
  const CarouselItem({super.key, required this.item, this.onPressed});

  final MediaRecommendation item;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return kIsTV
        ? tv.CarouselItem(key: key, item: item, onPressed: onPressed)
        : mobile.CarouselItem(key: key, item: item, onPressed: onPressed);
  }
}

class CarouselPlaceholder extends StatelessWidget {
  const CarouselPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return kIsTV ? tv.CarouselPlaceholder(key: key) : mobile.CarouselPlaceholder(key: key);
  }
}
