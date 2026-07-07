import 'dart:async';
import 'dart:convert';
import 'dart:developer' as dev;
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:image/image.dart' as img;
import 'package:path_provider/path_provider.dart';
import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/models/local/pending_polling_result_capture.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/services/notification_service.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/helpers/api_helper.dart';

Uint8List? _compressPollingResultImagePayload(Uint8List inputBytes) {
  try {
    if (inputBytes.isEmpty) {
      return null;
    }

    final decodedImage = img.decodeImage(inputBytes);
    if (decodedImage == null) {
      return null;
    }

    final orientedImage = img.bakeOrientation(decodedImage);
    final longestEdge = max(orientedImage.width, orientedImage.height);
    final resizedImage = longestEdge > 1280
        ? img.copyResize(
            orientedImage,
            width: orientedImage.width >= orientedImage.height ? 1280 : null,
            height: orientedImage.height > orientedImage.width ? 1280 : null,
          )
        : orientedImage;

    return Uint8List.fromList(img.encodeJpg(resizedImage, quality: 70));
  } catch (_) {
    return null;
  }
}

class PollingResultUploadQueueService extends GetxService {
  static const String _storageKey = 'pending_polling_result_uploads_v1';
  static const String _uploadDirectory = 'uploads/mobile/results';
  static const Duration _retryDelay = Duration(seconds: 30);

  final RxInt pendingCount = 0.obs;
  final RxString lastStatusMessage = ''.obs;

  bool _isProcessing = false;
  Timer? _retryTimer;

  static Future<PollingResultUploadQueueService> init() async {
    final service = PollingResultUploadQueueService();
    await service.refreshState();
    unawaited(service.processQueue());
    return service;
  }

  Future<void> refreshState() async {
    final queue = await _readQueue();
    pendingCount.value = queue.length;
    lastStatusMessage.value = queue.isEmpty
        ? ''
        : '${queue.length} result upload${queue.length == 1 ? '' : 's'} pending';
  }

  Future<bool> enqueueCapture({
    required String sourceImagePath,
    required Map<String, dynamic> requestPayload,
    required LocationPosition captureLocation,
  }) async {
    if (kIsWeb || captureLocation.isUnset) {
      return false;
    }

    final sourceFile = File(sourceImagePath);
    if (!await sourceFile.exists()) {
      return false;
    }

    final id = _newCaptureId();
    final queueDirectory = await _queueDirectory();
    final localImage = await sourceFile.copy('${queueDirectory.path}/$id.jpg');
    final capture = PendingPollingResultCapture(
      id: id,
      localImagePath: localImage.path,
      requestPayload: Map<String, dynamic>.from(requestPayload),
      captureLocation: captureLocation,
      capturedAt: DateTime.now(),
    );

    final queue = await _readQueue();
    queue.add(capture);
    await _writeQueue(queue);
    await refreshState();
    unawaited(processQueue(showNotifications: true));

    return true;
  }

  Future<void> processQueue({bool showNotifications = false}) async {
    if (kIsWeb || _isProcessing) {
      return;
    }

    if (!Get.isRegistered<AppLocalStorageService>()) {
      return;
    }

    _retryTimer?.cancel();
    _retryTimer = null;

    if (Get.find<AppLocalStorageService>().isNotLoggedIn()) {
      return;
    }

    if (!await APIHelper.isConnectedInternet()) {
      _scheduleRetry(showNotifications: showNotifications);
      return;
    }

    _isProcessing = true;
    try {
      final initialQueue = await _readQueue();
      for (final capture in initialQueue) {
        if (Get.find<AppLocalStorageService>().isNotLoggedIn()) {
          _scheduleRetry(showNotifications: showNotifications);
          return;
        }

        final result = await _uploadAndSubmit(capture);
        final latestQueue = await _readQueue();
        latestQueue.removeWhere((item) => item.id == capture.id);

        if (result.shouldRetry) {
          latestQueue.add(
            capture.copyWith(
              attemptCount: capture.attemptCount + 1,
              uploadedImagePath: result.uploadedImagePath.isNotEmpty
                  ? result.uploadedImagePath
                  : capture.uploadedImagePath,
              lastError: result.message,
            ),
          );
        } else {
          await _deleteCaptureFiles(capture);
        }

        await _writeQueue(latestQueue);
        await refreshState();

        if (showNotifications && result.message.isNotEmpty) {
          await _showUploadNotification(result);
        }
      }
    } finally {
      _isProcessing = false;
    }

    final remainingQueue = await _readQueue();
    if (remainingQueue.isNotEmpty) {
      _scheduleRetry(showNotifications: showNotifications);
    }
  }

  Future<_QueueUploadResult> _uploadAndSubmit(
    PendingPollingResultCapture capture,
  ) async {
    if (capture.uploadedImagePath.trim().isEmpty &&
        !await File(capture.localImagePath).exists()) {
      return const _QueueUploadResult.permanentFailure(
        'Saved capture image is missing. Please capture again.',
      );
    }

    final uploadedImagePath = capture.uploadedImagePath.trim().isNotEmpty
        ? capture.uploadedImagePath.trim()
        : await _uploadCaptureImage(capture);

    if (uploadedImagePath.isEmpty) {
      return const _QueueUploadResult.retry(
        'Image upload did not finish.',
      );
    }

    final submitResponse = await APIRepo.submitPollingResult(
      requestBody: {
        ...capture.requestPayload,
        'captured_image': uploadedImagePath,
        'capture_location': capture.captureLocation.toJson(),
      },
    );

    if (submitResponse == null) {
      return _QueueUploadResult.retry(
        'Result submission timeout or unstable network.',
        uploadedImagePath: uploadedImagePath,
      );
    }

    if (submitResponse.error) {
      return _resultFromApiError(
        submitResponse.statusCode,
        [
          submitResponse.errorMessage,
          'Result submission failed.',
        ],
        uploadedImagePath: uploadedImagePath,
      );
    }

    return const _QueueUploadResult.success(
      'Polling result uploaded successfully.',
    );
  }

  _QueueUploadResult _resultFromApiError(
    int statusCode,
    List<String> messages, {
    String uploadedImagePath = '',
  }) {
    final message = messages.firstWhere(
      (item) => item.trim().isNotEmpty,
      orElse: () => 'Unable to upload polling result.',
    );

    if (<int>{400, 403, 404, 413, 422}.contains(statusCode)) {
      return _QueueUploadResult.permanentFailure(message);
    }

    return _QueueUploadResult.retry(
      message,
      uploadedImagePath: uploadedImagePath,
    );
  }

  Future<String> _uploadCaptureImage(
    PendingPollingResultCapture capture,
  ) async {
    final originalImage = File(capture.localImagePath);
    if (!await originalImage.exists()) {
      return '';
    }

    final uploadFile = await _prepareUploadFile(capture);
    final uploadResponse = await APIRepo.uploadSingleImage(
      requestBody: FormData({
        'file': MultipartFile(
          uploadFile,
          filename: 'polling-result-${capture.id}.jpg',
          contentType: AppConstants.jpgFileContentType,
        ),
        'file_name': 'polling-result',
        'directory': _uploadDirectory,
      }),
    );

    if (uploadResponse == null || uploadResponse.error) {
      return '';
    }

    return uploadResponse.data.data.trim();
  }

  Future<File> _prepareUploadFile(PendingPollingResultCapture capture) async {
    final queueDirectory = await _queueDirectory();
    final compressedFile =
        File('${queueDirectory.path}/${capture.id}-upload.jpg');

    if (await compressedFile.exists()) {
      return compressedFile;
    }

    try {
      final originalFile = File(capture.localImagePath);
      final compressedBytes = await compute(
        _compressPollingResultImagePayload,
        await originalFile.readAsBytes(),
      );

      if (compressedBytes != null && compressedBytes.isNotEmpty) {
        return await compressedFile.writeAsBytes(compressedBytes);
      }
    } catch (error, stackTrace) {
      dev.log(
        'Polling result image compression failed: $error',
        name: 'PollingResultUploadQueueService',
        stackTrace: stackTrace,
      );
    }

    return File(capture.localImagePath);
  }

  Future<List<PendingPollingResultCapture>> _readQueue() async {
    if (!Get.isRegistered<AppLocalStorageService>()) {
      return [];
    }

    try {
      final raw = Get.find<AppLocalStorageService>().hiveBox.get(_storageKey);
      if (raw is! String || raw.trim().isEmpty) {
        return [];
      }

      final decoded = jsonDecode(raw);
      if (decoded is! List) {
        return [];
      }

      return decoded
          .map(PendingPollingResultCapture.getSafeObject)
          .whereType<PendingPollingResultCapture>()
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> _writeQueue(List<PendingPollingResultCapture> queue) async {
    if (!Get.isRegistered<AppLocalStorageService>()) {
      return;
    }

    await Get.find<AppLocalStorageService>().hiveBox.put(
          _storageKey,
          jsonEncode(queue.map((item) => item.toJson()).toList()),
        );
  }

  Future<Directory> _queueDirectory() async {
    final appDirectory = await getApplicationDocumentsDirectory();
    final queueDirectory = Directory(
      '${appDirectory.path}/waka_pending_polling_results',
    );
    if (!await queueDirectory.exists()) {
      await queueDirectory.create(recursive: true);
    }
    return queueDirectory;
  }

  Future<void> _deleteCaptureFiles(PendingPollingResultCapture capture) async {
    final files = [
      File(capture.localImagePath),
      File('${(await _queueDirectory()).path}/${capture.id}-upload.jpg'),
    ];

    for (final file in files) {
      try {
        if (await file.exists()) {
          await file.delete();
        }
      } catch (_) {}
    }
  }

  Future<void> _showUploadNotification(_QueueUploadResult result) async {
    if (result.isSuccess) {
      await AppNotificationService.showNotification(
        title: 'Result uploaded',
        message: 'Your saved polling result has reached WakaMap.',
      );
      return;
    }

    if (!result.shouldRetry) {
      await AppNotificationService.showNotification(
        title: 'Result not submitted',
        message: result.message,
      );
    }
  }

  void _scheduleRetry({required bool showNotifications}) {
    if (_retryTimer?.isActive ?? false) {
      return;
    }

    _retryTimer = Timer(
      _retryDelay,
      () => unawaited(processQueue(showNotifications: showNotifications)),
    );
  }

  String _newCaptureId() {
    final suffix = Random().nextInt(999999).toString().padLeft(6, '0');
    return '${DateTime.now().microsecondsSinceEpoch}-$suffix';
  }
}

class _QueueUploadResult {
  const _QueueUploadResult._({
    required this.isSuccess,
    required this.shouldRetry,
    required this.message,
    this.uploadedImagePath = '',
  });

  const _QueueUploadResult.success(String message)
      : this._(
          isSuccess: true,
          shouldRetry: false,
          message: message,
        );

  const _QueueUploadResult.retry(
    String message, {
    String uploadedImagePath = '',
  }) : this._(
          isSuccess: false,
          shouldRetry: true,
          message: message,
          uploadedImagePath: uploadedImagePath,
        );

  const _QueueUploadResult.permanentFailure(String message)
      : this._(
          isSuccess: false,
          shouldRetry: false,
          message: message,
        );

  final bool isSuccess;
  final bool shouldRetry;
  final String message;
  final String uploadedImagePath;
}
