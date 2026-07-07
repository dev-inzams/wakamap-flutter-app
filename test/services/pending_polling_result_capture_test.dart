import 'package:flutter_test/flutter_test.dart';
import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/models/local/pending_polling_result_capture.dart';

void main() {
  test('pending polling result capture survives json round trip', () {
    final capturedAt = DateTime.utc(2026, 6, 28, 10, 30);
    final capture = PendingPollingResultCapture(
      id: 'capture-1',
      localImagePath: '/tmp/capture-1.jpg',
      requestPayload: {
        'state_id': 25,
        'lga_id': 201,
        'ward_id': 301,
        'polling_unit_id': 401,
        'authorization_code': '123456',
      },
      captureLocation: LocationPosition(lat: 6.5103, lng: 3.3792),
      capturedAt: capturedAt,
      attemptCount: 2,
      lastError: 'Network timeout',
    );

    final restored = PendingPollingResultCapture.getSafeObject(
      capture.toJson(),
    );

    expect(restored, isNotNull);
    expect(restored!.id, 'capture-1');
    expect(restored.localImagePath, '/tmp/capture-1.jpg');
    expect(restored.requestPayload['authorization_code'], '123456');
    expect(restored.captureLocation.lat, 6.5103);
    expect(restored.captureLocation.lng, 3.3792);
    expect(restored.capturedAt, capturedAt);
    expect(restored.attemptCount, 2);
    expect(restored.lastError, 'Network timeout');
  });

  test('invalid pending polling result capture is rejected', () {
    final restored = PendingPollingResultCapture.getSafeObject({
      'id': 'capture-1',
      'localImagePath': '',
      'requestPayload': <String, dynamic>{},
      'captureLocation': LocationPosition().toJson(),
    });

    expect(restored, isNull);
  });
}
