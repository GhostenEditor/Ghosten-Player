import 'dart:ui';

import 'package:api/api.dart';
import 'package:flutter/material.dart';

import '../adaptive/mobile/components/carousel.dart' as mobile;
import '../adaptive/mobile/components/carousel_item.dart' as mobile;
import '../adaptive/tv/components/carousel.dart' as tv;
import '../adaptive/tv/components/carousel_item.dart' as tv;
import '../constants.dart';
import '../utils/player.dart';
import 'carousel_background.dart';

class Carousel extends StatefulWidget {
  const Carousel({super.key, required this.items, required this.mediaType});

  final List<MediaRecommendation> items;
  final MediaType mediaType;

  @override
  State<Carousel> createState() => _CarouselState();
}

class _CarouselState extends State<Carousel> {
  late final _backdrop = ValueNotifier<String?>(widget.items.firstOrNull?.backdrop);

  @override
  void didUpdateWidget(covariant Carousel oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.items != oldWidget.items) {
      _backdrop.value = widget.items.firstOrNull?.backdrop;
    }
  }

  @override
  void dispose() {
    _backdrop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Widget carousel = kIsTV
        ? tv.Carousel(
            itemCount: widget.items.length,
            onChange: (index) => _backdrop.value = widget.items[index].backdrop,
            itemBuilder: (context, index) => tv.CarouselItem(
              key: ValueKey(widget.items[index].id),
              item: widget.items[index],
              onPressed: () => toMediaPlayer(context, widget.mediaType, widget.items[index].id),
            ),
          )
        : mobile.Carousel(
            itemCount: widget.items.length,
            onChange: (index) => _backdrop.value = widget.items[index].backdrop,
            itemBuilder: (context, index) => mobile.CarouselItem(
              key: ValueKey(widget.items[index].id),
              item: widget.items[index],
              onPressed: () => toMediaPlayer(context, widget.mediaType, widget.items[index].id),
            ),
          );
    return SliverToBoxAdapter(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double height = clampDouble(constraints.maxWidth / 2.3, 200, 500);
          return SizedBox(
            height: height + MediaQuery.paddingOf(context).top,
            child: Stack(
              fit: .expand,
              children: [
                ListenableBuilder(
                  listenable: Listenable.merge([_backdrop]),
                  builder: (context, _) => CarouselBackground(src: _backdrop.value),
                ),
                SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      const Align(
                        alignment: .topLeft,
                        child: Focus(child: SizedBox(width: 200)),
                      ),
                      Expanded(child: carousel),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
