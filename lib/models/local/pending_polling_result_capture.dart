import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/utils/helpers/api_helper.dart';

class PendingPollingResultCapture {
  PendingPollingResultCapture({
    required this.id,
    required this.localImagePath,
    required this.requestPayload,
    required this.captureLocation,
    required this.capturedAt,
    this.uploadedImagePath = '',
    this.attemptCount = 0,
    this.lastError = '',
  });

  final String id;
  final String localImagePath;
  final Map<String, dynamic> requestPayload;
  final LocationPosition captureLocation;
  final DateTime capturedAt;
  final String uploadedImagePath;
  final int attemptCount;
  final String lastError;

  PendingPollingResultCapture copyWith({
    String? localImagePath,
    Map<String, dynamic>? requestPayload,
    LocationPosition? captureLocation,
    DateTime? capturedAt,
    String? uploadedImagePath,
    int? attemptCount,
    String? lastError,
  }) =>
      PendingPollingResultCapture(
        id: id,
        localImagePath: localImagePath ?? this.localImagePath,
        requestPayload: requestPayload ?? this.requestPayload,
        captureLocation: captureLocation ?? this.captureLocation,
        capturedAt: capturedAt ?? this.capturedAt,
        uploadedImagePath: uploadedImagePath ?? this.uploadedImagePath,
        attemptCount: attemptCount ?? this.attemptCount,
        lastError: lastError ?? this.lastError,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'localImagePath': localImagePath,
        'requestPayload': requestPayload,
        'captureLocation': captureLocation.toJson(),
        'capturedAt': capturedAt.toIso8601String(),
        'uploadedImagePath': uploadedImagePath,
        'attemptCount': attemptCount,
        'lastError': lastError,
      };

  factory PendingPollingResultCapture.fromJson(Map<String, dynamic> json) {
    final payload = json['requestPayload'];

    return PendingPollingResultCapture(
      id: APIHelper.getSafeString(json['id']),
      localImagePath: APIHelper.getSafeString(json['localImagePath']),
      requestPayload: payload is Map
          ? payload.map((key, value) => MapEntry(key.toString(), value))
          : <String, dynamic>{},
      captureLocation: LocationPosition.getSafeObject(json['captureLocation']),
      capturedAt: DateTime.tryParse(
            APIHelper.getSafeString(json['capturedAt']),
          ) ??
          DateTime.now(),
      uploadedImagePath: APIHelper.getSafeString(json['uploadedImagePath']),
      attemptCount: APIHelper.getSafeInt(json['attemptCount']),
      lastError: APIHelper.getSafeString(json['lastError']),
    );
  }

  static PendingPollingResultCapture? getSafeObject(dynamic value) {
    if (value is! Map<String, dynamic>) {
      return null;
    }

    final capture = PendingPollingResultCapture.fromJson(value);
    if (capture.id.isEmpty ||
        capture.localImagePath.isEmpty ||
        capture.requestPayload.isEmpty ||
        capture.captureLocation.isUnset) {
      return null;
    }

    return capture;
  }
}
