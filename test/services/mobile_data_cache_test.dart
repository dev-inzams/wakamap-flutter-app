import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:waka/services/mobile_data_cache.dart';

void main() {
  test('deduplicates concurrent mobile cache loads', () async {
    final completer = Completer<List<String>>();
    final key = 'test:concurrent:${DateTime.now().microsecondsSinceEpoch}';
    var loadCount = 0;

    Future<List<String>?> read() => MobileDataCache.remember<List<String>>(
          key: key,
          ttl: const Duration(minutes: 1),
          decode: (json) => (json as List).cast<String>(),
          encode: (value) => value,
          shouldCache: (value) => value.isNotEmpty,
          load: () {
            loadCount++;
            return completer.future;
          },
        );

    final first = read();
    final second = read();
    completer.complete(['cached']);

    expect(await first, ['cached']);
    expect(await second, ['cached']);
    expect(loadCount, 1);
  });

  test('reuses a fresh in-memory value', () async {
    final key = 'test:memory:${DateTime.now().microsecondsSinceEpoch}';
    var loadCount = 0;

    Future<List<String>?> read() => MobileDataCache.remember<List<String>>(
          key: key,
          ttl: const Duration(minutes: 1),
          decode: (json) => (json as List).cast<String>(),
          encode: (value) => value,
          shouldCache: (value) => value.isNotEmpty,
          load: () async {
            loadCount++;
            return ['cached'];
          },
        );

    expect(await read(), ['cached']);
    expect(await read(), ['cached']);
    expect(loadCount, 1);
  });
}
