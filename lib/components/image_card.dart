import 'package:flutter/material.dart';

import '../adaptive/mobile/components/image_card.dart' as mobile;
import '../adaptive/tv/components/image_card.dart' as tv;
import '../constants.dart';

class ImageCard extends StatelessWidget {
  const ImageCard({
    super.key,
    this.src,
    this.fit,
    this.onTap,
    this.title,
    this.subtitle,
    this.width,
    this.height,
    this.padding,
    this.placeholder,
    this.floating,
    this.onLongPress,
    this.direction = .vertical,
    this.autofocus = false,
    this.backgroundColor,
  });

  final String? src;
  final BoxFit? fit;
  final double? width;
  final double? height;
  final Widget? title;
  final Widget? subtitle;
  final EdgeInsets? padding;
  final Widget? floating;
  final Widget? placeholder;
  final GestureTapCallback? onTap;
  final GestureLongPressCallback? onLongPress;
  final Axis direction;
  final bool autofocus;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return kIsTV
        ? tv.ImageCard(
            key: key,
            src: src,
            fit: fit,
            onTap: onTap,
            title: title,
            subtitle: subtitle,
            width: width,
            height: height,
            padding: padding,
            placeholder: placeholder,
            floating: floating,
            onLongPress: onLongPress,
            direction: direction,
            autofocus: autofocus,
            backgroundColor: backgroundColor,
          )
        : mobile.ImageCard(
            key: key,
            src: src,
            fit: fit,
            onTap: onTap,
            title: title,
            subtitle: subtitle,
            width: width,
            height: height,
            padding: padding,
            placeholder: placeholder,
            floating: floating,
            onLongPress: onLongPress,
            direction: direction,
            autofocus: autofocus,
            backgroundColor: backgroundColor,
          );
  }
}

class ImageCardPlaceholder extends StatelessWidget {
  const ImageCardPlaceholder({super.key, this.size});

  final Size? size;

  @override
  Widget build(BuildContext context) {
    return kIsTV ? tv.ImageCardPlaceholder(key: key, size: size) : mobile.ImageCardPlaceholder(key: key, size: size);
  }
}
