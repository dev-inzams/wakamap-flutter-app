import 'package:get/get.dart';
import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/models/api_responses/inec_option.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:waka/ui/constants/ui_constants.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';
import 'package:waka/utils/helpers/map_helper.dart';
import 'package:waka/utils/google_api_repo.dart';

class BoothScreenController extends GetxController {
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

  bool _isDirectionsLoading = false;
  bool get isDirectionsLoading => _isDirectionsLoading;
  set isDirectionsLoading(bool value) {
    _isDirectionsLoading = value;
    update();
  }

  bool get canSelectLga => selectedStateId != null && !isLgaLoading;
  bool get canSelectWard => selectedLgaId != null && !isWardLoading;
  bool get canSelectPollingUnit =>
      selectedWardId != null && !isPollingUnitLoading;

  bool get canGetDirections =>
      selectedStateId != null &&
      selectedLgaId != null &&
      selectedWardId != null &&
      selectedPollingUnitId != null &&
      !isDirectionsLoading;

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

  Future<void> onGetDirectionsTap() async {
    if (!canGetDirections) {
      AppHelper.showSnackBar(
        'Please select State, LGA, Ward, and Polling Unit',
      );
      return;
    }

    final stateName = _findNameById(states, selectedStateId);
    final lgaName = _findNameById(lgas, selectedLgaId);
    final wardName = _findNameById(wards, selectedWardId);
    final pollingUnitName = _findNameById(pollingUnits, selectedPollingUnitId);

    if ([stateName, lgaName, wardName, pollingUnitName].any((e) => e.isEmpty)) {
      AppHelper.showSnackBar('Please complete all required selections');
      return;
    }

    isDirectionsLoading = true;
    final destinationText =
        '$pollingUnitName, $wardName, $lgaName, $stateName, Nigeria';
    final destinationPosition = await _resolveDestinationPosition(
      destinationText: destinationText,
    );

    if (destinationPosition.isUnset) {
      isDirectionsLoading = false;
      AppHelper.showSnackBar(
        'Could not resolve location for selected polling unit',
      );
      return;
    }

    final currentLocation = await AppMapHelper.getCurrentLocationPosition(
      showErrorDialog: false,
    );

    await AppHelper.openGoogleMapNavigation(
      origin: currentLocation.isSet ? currentLocation : LocationPosition(),
      destination: destinationPosition,
      destinationPlaceName: pollingUnitName,
    );

    isDirectionsLoading = false;
  }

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

  String _findNameById(List<InecOption> options, String? id) {
    if (id == null || id.isEmpty) {
      return '';
    }
    for (final option in options) {
      if (option.id == id) {
        return option.name;
      }
    }
    return '';
  }

  Future<LocationPosition> _resolveDestinationPosition({
    required String destinationText,
  }) async {
    final geocodeResponse = await GoogleAPIRepo.reverseGeocoding(
      queries: {
        'address': destinationText,
        'key': AppConstants.googleAPIKey,
      },
    );

    if (geocodeResponse is! Map<String, dynamic>) {
      return LocationPosition();
    }

    final results = APIHelper.getSafeList(geocodeResponse['results']);
    if (results.isEmpty) {
      return LocationPosition();
    }

    final firstResult = results.first;
    if (firstResult is! Map<String, dynamic>) {
      return LocationPosition();
    }

    final geometry = firstResult['geometry'];
    if (geometry is! Map<String, dynamic>) {
      return LocationPosition();
    }

    final location = geometry['location'];
    if (location is! Map<String, dynamic>) {
      return LocationPosition();
    }

    final lat = APIHelper.getSafeDouble(
      location['lat'],
      AppConstants.unknownLatLongValue,
    );
    final lng = APIHelper.getSafeDouble(
      location['lng'],
      AppConstants.unknownLatLongValue,
    );

    return LocationPosition(lat: lat, lng: lng);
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
    if (isDirectionsLoading) {
      return 'Opening map directions...';
    }
    return '';
  }

  String get buttonLabel {
    if (isDirectionsLoading) {
      return 'STARTING NAVIGATION...';
    }
    return 'GET DIRECTIONS';
  }

  String get fallbackErrorMessage => AppUIConstants.somethingWentWrongMessage;
}
