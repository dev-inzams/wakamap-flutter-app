import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:waka/services/local_storage.dart';

class MobileDataCache {
  MobileDataCache._();

  static final Map<String, _MemoryCacheEntry> _memory = {};
  static final Map<String, Future<Object?>> _inFlight = {};

  static Future<T?> remember<T>({
    required String key,
    required Duration ttl,
    required T? Function(dynamic json) decode,
    required Object? Function(T value) encode,
    required Future<T?> Function() load,
    required bool Function(T value) shouldCache,
  }) async {
    if (kIsWeb) {
      return load();
    }

    final now = DateTime.now();
    final memoryEntry = _memory[key];
    if (memoryEntry != null && memoryEntry.expiresAt.isAfter(now)) {
      return memoryEntry.value as T;
    }

    final stored = _readStored(key, decode);
    if (stored != null) {
      _memory[key] = _MemoryCacheEntry(
        value: stored.value,
        expiresAt: stored.expiresAt,
      );
      return stored.value;
    }

    final existing = _inFlight[key];
    if (existing != null) {
      return await existing as T?;
    }

    final request = load();
    _inFlight[key] = request;
    try {
      final value = await request;
      if (value != null && shouldCache(value)) {
        final expiresAt = DateTime.now().add(ttl);
        _memory[key] = _MemoryCacheEntry(
          value: value,
          expiresAt: expiresAt,
        );
        await _writeStored(key, encode(value), expiresAt);
      }
      return value;
    } finally {
      _inFlight.remove(key);
    }
  }

  static _StoredCacheEntry<T>? _readStored<T>(
    String key,
    T? Function(dynamic json) decode,
  ) {
    if (!Get.isRegistered<AppLocalStorageService>()) {
      return null;
    }

    try {
      final storage = Get.find<AppLocalStorageService>();
      final raw = storage.hiveBox.get(key);
      if (raw is! String) {
        return null;
      }
      final envelope = jsonDecode(raw);
      if (envelope is! Map<String, dynamic>) {
        return null;
      }
      final expiresAt = DateTime.tryParse(
        envelope['expiresAt']?.toString() ?? '',
      );
      if (expiresAt == null || !expiresAt.isAfter(DateTime.now())) {
        storage.hiveBox.delete(key);
        return null;
      }
      final value = decode(envelope['data']);
      if (value == null) {
        return null;
      }
      return _StoredCacheEntry(value: value, expiresAt: expiresAt);
    } catch (_) {
      return null;
    }
  }

  static Future<void> _writeStored(
    String key,
    Object? data,
    DateTime expiresAt,
  ) async {
    if (!Get.isRegistered<AppLocalStorageService>()) {
      return;
    }

    try {
      await Get.find<AppLocalStorageService>().hiveBox.put(
            key,
            jsonEncode({
              'expiresAt': expiresAt.toIso8601String(),
              'data': data,
            }),
          );
    } catch (_) {}
  }
}

class _MemoryCacheEntry {
  const _MemoryCacheEntry({
    required this.value,
    required this.expiresAt,
  });

  final Object? value;
  final DateTime expiresAt;
}

class _StoredCacheEntry<T> {
  const _StoredCacheEntry({
    required this.value,
    required this.expiresAt,
  });

  final T value;
  final DateTime expiresAt;
}
