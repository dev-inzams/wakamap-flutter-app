import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

class MobilePerformanceService {
  MobilePerformanceService._();

  static const int _decodedImageCacheBytes = 40 * 1024 * 1024;
  static const int _decodedImageCount = 70;

  static void configure() {
    if (kIsWeb) {
      return;
    }

    final imageCache = PaintingBinding.instance.imageCache;
    imageCache.maximumSize = _decodedImageCount;
    imageCache.maximumSizeBytes = _decodedImageCacheBytes;
  }

  static void runAfterFirstFrame(Future<void> Function() callback) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(callback());
    });
  }
}

class WakaImageCacheManager {
  WakaImageCacheManager._();

  static final CacheManager _mobileCache = CacheManager(
    Config(
      'wakaImagesV1',
      stalePeriod: const Duration(days: 14),
      maxNrOfCacheObjects: 180,
    ),
  );

  static BaseCacheManager get instance =>
      kIsWeb ? DefaultCacheManager() : _mobileCache;

  static CachedNetworkImageProvider provider(
    String url, {
    int? maxHeight,
    int? maxWidth,
  }) =>
      CachedNetworkImageProvider(
        url,
        cacheManager: instance,
        maxHeight: maxHeight,
        maxWidth: maxWidth,
      );
}
