import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:waka/models/api_responses/inec_option.dart';
import 'package:waka/services/notification_service.dart';
import 'package:waka/services/polling_result_upload_queue_service.dart';
import 'package:waka/ui/constants/ui_constants.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';
import 'package:waka/utils/helpers/image_picker_helper.dart';
import 'package:waka/utils/helpers/map_helper.dart';

class ResultsScreenController extends GetxController {
  final TextEditingController authorizationCodeController =
      TextEditingController();

  final List<InecOption> states = [
    InecOption(id: '1', name: '01 - ABIA'),
    InecOption(id: '2', name: '02 - ADAMAWA'),
    InecOption(id: '3', name: '03 - AKWA IBOM'),
    InecOption(id: '4', name: '04 - ANAMBRA'),
    InecOption(id: '5', name: '05 - BAUCHI'),
    InecOption(id: '6', name: '06 - BAYELSA'),
    InecOption(id: '7', name: '07 - BENUE'),
    InecOption(id: '8', name: '08 - BORNO'),
    InecOption(id: '9', name: '09 - CROSS RIVER'),
    InecOption(id: '10', name: '10 - DELTA'),
    InecOption(id: '11', name: '11 - EBONYI'),
    InecOption(id: '12', name: '12 - EDO'),
    InecOption(id: '13', name: '13 - EKITI'),
    InecOption(id: '14', name: '14 - ENUGU'),
    InecOption(id: '15', name: '37 - FCT'),
    InecOption(id: '16', name: '15 - GOMBE'),
    InecOption(id: '17', name: '16 - IMO'),
    InecOption(id: '18', name: '17 - JIGAWA'),
    InecOption(id: '19', name: '18 - KADUNA'),
    InecOption(id: '20', name: '19 - KANO'),
    InecOption(id: '21', name: '20 - KATSINA'),
    InecOption(id: '22', name: '21 - KEBBI'),
    InecOption(id: '23', name: '22 - KOGI'),
    InecOption(id: '24', name: '23 - KWARA'),
    InecOption(id: '25', name: '24 - LAGOS'),
    InecOption(id: '26', name: '25 - NASARAWA'),
    InecOption(id: '27', name: '26 - NIGER'),
    InecOption(id: '28', name: '27 - OGUN'),
    InecOption(id: '29', name: '28 - ONDO'),
    InecOption(id: '30', name: '29 - OSUN'),
    InecOption(id: '31', name: '30 - OYO'),
    InecOption(id: '32', name: '31 - PLATEAU'),
    InecOption(id: '33', name: '32 - RIVERS'),
    InecOption(id: '34', name: '33 - SOKOTO'),
    InecOption(id: '35', name: '34 - TARABA'),
    InecOption(id: '36', name: '35 - YOBE'),
    InecOption(id: '37', name: '36 - ZAMFARA'),
  ];

  List<InecOption> _lgas = [];
  List<InecOption> get lgas => _lgas;
  set lgas(List<InecOption> value) {
    _lgas = value;
    update();
  }

  List<InecOption> _wards = [];
  List<InecOption> get wards => _wards;
  set wards(List<InecOption> value) {
    _wards = value;
    update();
  }

  List<InecOption> _pollingUnits = [];
  List<InecOption> get pollingUnits => _pollingUnits;
  set pollingUnits(List<InecOption> value) {
    _pollingUnits = value;
    update();
  }

  String? _selectedStateId;
  String? get selectedStateId => _selectedStateId;
  set selectedStateId(String? value) {
    _selectedStateId = value;
    update();
  }

  String? _selectedLgaId;
  String? get selectedLgaId => _selectedLgaId;
  set selectedLgaId(String? value) {
    _selectedLgaId = value;
    update();
  }

  String? _selectedWardId;
  String? get selectedWardId => _selectedWardId;
  set selectedWardId(String? value) {
    _selectedWardId = value;
    update();
  }

  String? _selectedPollingUnitId;
  String? get selectedPollingUnitId => _selectedPollingUnitId;
  set selectedPollingUnitId(String? value) {
    _selectedPollingUnitId = value;
    update();
  }

  bool _isLgaLoading = false;
  bool get isLgaLoading => _isLgaLoading;
  set isLgaLoading(bool value) {
    _isLgaLoading = value;
    update();
  }

  bool _isWardLoading = false;
  bool get isWardLoading => _isWardLoading;
  set isWardLoading(bool value) {
    _isWardLoading = value;
    update();
  }

  bool _isPollingUnitLoading = false;
  bool get isPollingUnitLoading => _isPollingUnitLoading;
  set isPollingUnitLoading(bool value) {
    _isPollingUnitLoading = value;
    update();
  }

  bool _isCaptureLoading = false;
  bool get isCaptureLoading => _isCaptureLoading;
  set isCaptureLoading(bool value) {
    _isCaptureLoading = value;
    update();
  }

  bool get canSelectLga => selectedStateId != null && !isLgaLoading;
  bool get canSelectWard => selectedLgaId != null && !isWardLoading;
  bool get canSelectPollingUnit =>
      selectedWardId != null && !isPollingUnitLoading;

  String get authorizationCode => authorizationCodeController.text.trim();

  bool get canCapture =>
      selectedStateId != null &&
      selectedLgaId != null &&
      selectedWardId != null &&
      selectedPollingUnitId != null &&
      authorizationCode.length == 6 &&
      !isCaptureLoading;

  Future<void> onStateChanged(String? value) async {
    selectedStateId = (value?.isEmpty ?? true) ? null : value;
    _resetLga();
    _resetWard();
    _resetPollingUnit();

    if (selectedStateId == null) {
      return;
    }

    await _loadLgas(stateId: selectedStateId!);
  }

  Future<void> onLgaChanged(String? value) async {
    selectedLgaId = (value?.isEmpty ?? true) ? null : value;
    _resetWard();
    _resetPollingUnit();

    if (selectedLgaId == null) {
      return;
    }

    await _loadWards(lgaId: selectedLgaId!);
  }

  Future<void> onWardChanged(String? value) async {
    selectedWardId = (value?.isEmpty ?? true) ? null : value;
    _resetPollingUnit();

    if (selectedWardId == null) {
      return;
    }

    await _loadPollingUnits(wardId: selectedWardId!);
  }

  void onPollingUnitChanged(String? value) {
    selectedPollingUnitId = (value?.isEmpty ?? true) ? null : value;
  }

  Future<void> onCaptureTap() async {
    if (!canCapture) {
      AppHelper.showSnackBar(
        'Please complete State, LGA, Ward, Polling Unit and 6-digit authorization code',
      );
      return;
    }

    isCaptureLoading = true;
    try {
      final verifyResponse = await _callWithSingleRetry(
        () => APIRepo.verifyPollingResultCode(
          requestBody: _basePayload,
        ),
      );

      if (verifyResponse?.error ?? true) {
        await APIHelper.onError(apiResponse: verifyResponse, showError: true);
        return;
      }

      final pickedImage = await ImagePickerHelper.getCameraImage();
      if (pickedImage == null) {
        AppHelper.showSnackBar('Capture cancelled.');
        return;
      }

      final locationAtCapture = await AppMapHelper.getCurrentLocationPosition(
        showErrorDialog: false,
      );

      if (locationAtCapture.isUnset) {
        AppHelper.showSnackBar(
          'Location could not be detected. Please enable location and try again.',
        );
        return;
      }

      if (!Get.isRegistered<PollingResultUploadQueueService>()) {
        AppHelper.showSnackBar(
          'Capture queue is not ready. Please restart the app and try again.',
        );
        return;
      }

      final queued =
          await Get.find<PollingResultUploadQueueService>().enqueueCapture(
        sourceImagePath: pickedImage.path,
        requestPayload: _basePayload,
        captureLocation: locationAtCapture,
      );

      if (!queued) {
        AppHelper.showSnackBar(
          'Capture could not be saved on this device. Please try again.',
        );
        return;
      }

      authorizationCodeController.clear();
      AppHelper.showSnackBar(
        'Capture saved. We are uploading it in the background.',
      );
      await AppNotificationService.showNotification(
        title: 'Capture saved',
        message: 'Your polling result is saved and uploading to WakaMap.',
      );
    } finally {
      isCaptureLoading = false;
    }
  }

  Future<T?> _callWithSingleRetry<T>(Future<T?> Function() callback) async {
    T? response = await callback();
    if (response != null) {
      return response;
    }

    await Future<void>.delayed(const Duration(milliseconds: 450));
    return await callback();
  }

  Map<String, dynamic> get _basePayload => {
        'state_id': int.parse(selectedStateId!),
        'lga_id': int.parse(selectedLgaId!),
        'ward_id': int.parse(selectedWardId!),
        'polling_unit_id': int.parse(selectedPollingUnitId!),
        'authorization_code': authorizationCode,
      };

  Future<void> _loadLgas({
    required String stateId,
  }) async {
    isLgaLoading = true;
    final response = await APIRepo.getInecLgas(stateId: stateId);
    isLgaLoading = false;

    if (response?.error ?? true) {
      await APIHelper.onError(apiResponse: response, showError: true);
      return;
    }

    lgas = response!.data;
  }

  Future<void> _loadWards({
    required String lgaId,
  }) async {
    isWardLoading = true;
    final response = await APIRepo.getInecWards(lgaId: lgaId);
    isWardLoading = false;

    if (response?.error ?? true) {
      await APIHelper.onError(apiResponse: response, showError: true);
      return;
    }

    wards = response!.data;
  }

  Future<void> _loadPollingUnits({
    required String wardId,
  }) async {
    isPollingUnitLoading = true;
    final response = await APIRepo.getInecPollingUnits(wardId: wardId);
    isPollingUnitLoading = false;

    if (response?.error ?? true) {
      await APIHelper.onError(apiResponse: response, showError: true);
      return;
    }

    pollingUnits = response!.data;
  }

  void _resetLga() {
    lgas = [];
    selectedLgaId = null;
  }

  void _resetWard() {
    wards = [];
    selectedWardId = null;
  }

  void _resetPollingUnit() {
    pollingUnits = [];
    selectedPollingUnitId = null;
  }

  String get loadingMessage {
    if (isLgaLoading) {
      return 'Loading local governments...';
    }
    if (isWardLoading) {
      return 'Loading wards...';
    }
    if (isPollingUnitLoading) {
      return 'Loading polling units...';
    }
    if (isCaptureLoading) {
      return 'Verifying code and opening camera...';
    }
    return '';
  }

  String get buttonLabel {
    if (isCaptureLoading) {
      return 'PROCESSING...';
    }
    return 'CAPTURE';
  }

  String get fallbackErrorMessage => AppUIConstants.somethingWentWrongMessage;

  @override
  void onInit() {
    super.onInit();
    authorizationCodeController.addListener(update);
  }

  @override
  void onClose() {
    authorizationCodeController.removeListener(update);
    authorizationCodeController.dispose();
    super.onClose();
  }
}
