import 'dart:typed_data';
import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:waka/services/mobile_performance_service.dart';
import 'package:waka/ui/constants/asset_images.dart';
import 'package:waka/ui/widgets/core_widgets/loading.dart';

class MixedImageWidget extends StatelessWidget {
  final dynamic imageData;
  final BoxFit boxFit;
  final int? cacheHeight;
  final int? cacheWidth;
  final Widget Function(
    BuildContext context,
    ImageProvider<Object> imageProvider,
  )? imageBuilder;
  final String placeholderImageAssetLocation;
  const MixedImageWidget({
    super.key,
    required this.imageData,
    this.boxFit = BoxFit.cover,
    this.cacheHeight,
    this.cacheWidth,
    this.imageBuilder,
    this.placeholderImageAssetLocation =
        AppAssetImage.imagePlaceholderIconImage,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveCacheWidth = cacheWidth ??
        math.min(
          (MediaQuery.sizeOf(context).width *
                  MediaQuery.devicePixelRatioOf(context))
              .round(),
          1440,
        );
    final placeholderImageWidget = Image.asset(
      placeholderImageAssetLocation,
      fit: BoxFit.contain,
    );
    final placeholderProvider = Image.asset(
      placeholderImageAssetLocation,
      fit: BoxFit.contain,
    ).image;
    Widget buildPlaceholder() => imageBuilder == null
        ? Image.asset(
            placeholderImageAssetLocation,
            fit: BoxFit.contain,
          )
        : imageBuilder!.call(context, placeholderProvider);
    final memoryImageWidget =
        Image.memory((imageData is Uint8List) ? imageData : Uint8List(0));
    if (imageData is String) {
      return imageData.isEmpty
          ? buildPlaceholder()
          : CachedNetworkImage(
              imageUrl: imageData,
              cacheManager: WakaImageCacheManager.instance,
              placeholder: (context, url) =>
                  const LoadingImagePlaceholderWidget(),
              errorWidget: (context, url, error) => buildPlaceholder(),
              imageBuilder: imageBuilder,
              memCacheHeight: cacheHeight,
              memCacheWidth: effectiveCacheWidth,
              maxWidthDiskCache: effectiveCacheWidth,
              fit: boxFit,
            );
    }
    if (imageData is Uint8List) {
      return imageBuilder == null
          ? Image.memory(
              imageData,
              fit: boxFit,
              cacheHeight: cacheHeight,
              cacheWidth: cacheWidth,
            )
          : imageBuilder!.call(context, memoryImageWidget.image);
    }
    return imageBuilder == null
        ? placeholderImageWidget
        : imageBuilder!.call(context, placeholderImageWidget.image);
  }
}
