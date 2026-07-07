import 'package:flutter_test/flutter_test.dart';
import 'package:waka/services/app_link_service.dart';

void main() {
  group('AppLinkService.extractPlaceCode', () {
    test('extracts code from verified website link', () {
      final code = AppLinkService.extractPlaceCode(
        Uri.parse('https://wakamap.com/connect/ChIJ_example-123'),
      );

      expect(code, 'ChIJ_example-123');
    });

    test('extracts code from custom scheme fallback', () {
      final code = AppLinkService.extractPlaceCode(
        Uri.parse('wakamap://connect/ChIJ_custom-456'),
      );

      expect(code, 'ChIJ_custom-456');
    });

    test('ignores unrelated links', () {
      final code = AppLinkService.extractPlaceCode(
        Uri.parse('https://example.com/connect/ChIJ_example-123'),
      );

      expect(code, isNull);
    });
  });
}
