import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:waka/models/api_responses/core_api_responses/paginated_data_response.dart';
import 'package:waka/models/api_responses/google_nearby_places.dart';
import 'package:waka/models/api_responses/nearby_service.dart';
import 'package:waka/models/api_responses/nearby_service_details.dart';
import 'package:waka/models/enums/ui/nearest_suggestion_screen_mode.dart';
import 'package:waka/models/enums/ui/nearest_suggestion_tab.dart';
import 'package:waka/models/local/local_data.dart';
import 'package:waka/models/local/nearby_service_short_details.dart';
import 'package:waka/ui/constants/ui_constants.dart';
import 'package:waka/ui/screens/home_navigator/home/home_screen_controller.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/app_singleton.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/google_api_repo.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';
import 'package:waka/utils/helpers/map_helper.dart';

class NearestSuggestionPersistantBottomSheetController extends GetxController {
  int selectedHotel = -1;
  List<NearbyServiceShortDetails> nearbyServiceCategories =
      AppLocalData.nearbyServiceKeywords;
  NearbyServiceShortDetails selectedNearbyServiceCategory =
      NearbyServiceShortDetails();
  List<GoogleNearbyPlaceResult> nearbyServicesFromGoogle = [];
  GoogleNearbyPlaceResult selectedNearbyServicesFromGoogle =
      GoogleNearbyPlaceResult.empty();
  List<NearbyService> categories = [];
  NearbyService selectedCategory = NearbyService.empty();
  NearbyServiceDetails selectedService = NearbyServiceDetails.empty();
  NearbyServiceDetails selectedServiceDetails = NearbyServiceDetails.empty();

  PagingController<int, NearbyServiceDetails> nearbyServicesPagingController =
      PagingController(firstPageKey: 1);
  NearestSuggestionTab _currentTab = NearestSuggestionTab.none;
  NearestSuggestionTab get currentTab => _currentTab;
  set currentTab(NearestSuggestionTab value) {
    _currentTab = value;
    update();
  }

  bool _isServiceDetailsShrinked = false;
  bool get isServiceDetailsShrinked => _isServiceDetailsShrinked;
  set isServiceDetailsShrinked(bool value) {
    _isServiceDetailsShrinked = value;
    update();
  }

  bool _isServiceDetailsLoading = false;
  bool get isServiceDetailsLoading => _isServiceDetailsLoading;
  set isServiceDetailsLoading(bool value) {
    _isServiceDetailsLoading = value;
    update();
  }

  bool _isGoogleNearbyServiceLoading = false;
  bool get isGoogleNearbyServiceLoading => _isGoogleNearbyServiceLoading;
  set isGoogleNearbyServiceLoading(bool value) {
    _isGoogleNearbyServiceLoading = value;
    update();
  }

  bool _isServiceCategoryLoading = false;
  bool get isServiceCategoryLoading => _isServiceCategoryLoading;
  set isServiceCategoryLoading(bool value) {
    _isServiceCategoryLoading = value;
    update();
  }

  NearestSuggestionUIMode _currentUIMode = NearestSuggestionUIMode.category;
  NearestSuggestionUIMode get currentUIMode => _currentUIMode;
  set currentUIMode(NearestSuggestionUIMode value) {
    _currentUIMode = value;
    update();
  }

  bool _hasInitialNearbyLoadTriggered = false;

  void onCategoryTapped(NearbyService category) {
    selectedCategory = category;
    nearbyServicesPagingController.refresh();
    currentUIMode = NearestSuggestionUIMode.services;
    isServiceDetailsShrinked = false;
    HomeScreenController.homeScreenController
        ?.removeNearestSuggestionLocationMapMarker();
    HomeScreenController.homeScreenController?.panelController
        .animatePanelToPosition(1);
  }

  void onNearbyServiceCategoryTapped(NearbyServiceShortDetails category) {
    selectedNearbyServiceCategory = category;
    currentUIMode = NearestSuggestionUIMode.services;
    isServiceDetailsShrinked = false;
    HomeScreenController.homeScreenController
        ?.removeNearestSuggestionLocationMapMarker();
    HomeScreenController.homeScreenController?.panelController
        .animatePanelToPosition(1);
    getNearbyServicesFromGoogle(type: selectedNearbyServiceCategory.typeName);
  }

  void onGoogleNearbyServiceTapped(GoogleNearbyPlaceResult service) {
    selectedNearbyServicesFromGoogle = service;
    currentUIMode = NearestSuggestionUIMode.serviceDetails;
    HomeScreenController.homeScreenController
        ?.markNearestSuggestionLocationMarker(
      latitude: service.geometry.location.lat,
      longitude: service.geometry.location.lng,
    );
    update();
  }

  void onServiceTapped(NearbyServiceDetails service) {
    selectedService = service;
    getNearbyServiceDetails();
    currentUIMode = NearestSuggestionUIMode.serviceDetails;
    HomeScreenController.homeScreenController
        ?.markNearestSuggestionLocationMarker(
      latitude: selectedService.position.lat,
      longitude: selectedService.position.lng,
    );
  }

  void onServiceDetailsBackButtonTapped() {
    selectedServiceDetails = NearbyServiceDetails.empty();
    currentUIMode = NearestSuggestionUIMode.services;
    HomeScreenController.homeScreenController
        ?.removeNearestSuggestionLocationMapMarker();
  }

  void onHotelTabTapped() {
    _currentTab = NearestSuggestionTab.hotel;
    _currentUIMode = NearestSuggestionUIMode.hotelList;
    update();
  }

  void onCarTabTapped() {
    _currentTab = NearestSuggestionTab.car;
    _currentUIMode = NearestSuggestionUIMode.carList;
    update();
  }

  void onRestaurantTabTapped() {
    _currentTab = NearestSuggestionTab.restaurant;
    _currentUIMode = NearestSuggestionUIMode.restaurantList;
    update();
  }

  void onHotelListItemTapped(int index) {
    selectedHotel = index;
    currentUIMode = NearestSuggestionUIMode.hotelDetails;
  }

  void onHotelDetailsBackButtonTapped() {
    selectedHotel = -1;
    currentUIMode = NearestSuggestionUIMode.hotelList;
  }

  Future<void> getNearbyServiceCategories() async {
    isServiceCategoryLoading = true;
    final response = await APIRepo.getNearbyServiceCategories();
    isServiceCategoryLoading = false;
    if (response?.error ?? true) {
      APIHelper.onListError(
        response,
        onTryRetry: () {},
      );
      return;
    }
    // On sucesss
    categories = response!.data;
    update();
  }

  Future<void> getNearbyServices({required int currenPageIndex}) async {
    // isLoading = true;
    final response = await APIRepo.getNearbyServices(
      queries: {
        'category': selectedCategory.id,
        'page': currenPageIndex.toString(),
      },
    );
    // isLoading = false;
    if (response?.error ?? true) {
      final shouldRetry = await APIHelper.onError(
        apiResponse: response,
      );
      if (shouldRetry) {
        getNearbyServices(currenPageIndex: currenPageIndex);
        return;
      }
      nearbyServicesPagingController.error =
          response?.errorMessage ?? AppUIConstants.somethingWentWrongMessage;
      return;
    }
    _onSuccessGetNearbyServices(response!.data);
  }

  void _onSuccessGetNearbyServices(
    PaginatedDataResponse<NearbyServiceDetails> responseData,
  ) {
    final isLastPage = !responseData.hasNextPage;

    if (isLastPage) {
      nearbyServicesPagingController.appendLastPage(responseData.docs);
      return;
    }
    final nextPageNumber = responseData.page + 1;
    nearbyServicesPagingController.appendPage(
      responseData.docs,
      nextPageNumber,
    );
  }

  Future<void> getNearbyServiceDetails() async {
    isServiceDetailsLoading = true;
    final response = await APIRepo.getNearbyServiceDetails(
      queries: {'_id': selectedService.id},
    );
    isServiceDetailsLoading = false;
    if (response?.error ?? true) {
      final shouldRetry = await APIHelper.onError(
        apiResponse: response,
      );
      if (shouldRetry) {
        getNearbyServiceDetails();
        return;
      }
      return;
    }
    // On sucesss
    selectedServiceDetails = response!.data;
    update();
  }

  Future<void> getNearbyServicesFromGoogle({required String type}) async {
    final isLocationReady = await _ensureLocationReadyForNearbySearch();
    if (isLocationReady == false) {
      return;
    }

    isGoogleNearbyServiceLoading = true;
    final response = await GoogleAPIRepo.getNearbyPlaces(
      queries: {
        'key': AppConstants.googleAPIKey,
        'type': type,
        'location':
            AppSingleton.instance.lastCurrentLocation.toGoogleAPILocation,
        'radius': '3000',
      },
    );
    isGoogleNearbyServiceLoading = false;
    if (response?.status != 'OK') {
      final isInternetConnected = await APIHelper.isConnectedInternet();
      if (isInternetConnected == false) {
        AppHelper.showSnackBar(
          'No internet connection. Some features may not work properly.',
        );
        return;
      }

      // Avoid blocking dialogs from background panel fetches while user is in other flows.
      if (_isNearestSuggestionForegroundActive) {
        AppHelper.showSnackBar(
          'Failed to get service details. Please try again.',
        );
      }
      return;
    }
    // On sucesss
    nearbyServicesFromGoogle = response!.results;
    update();
  }

  bool get _isNearestSuggestionForegroundActive {
    final homeController = HomeScreenController.homeScreenController;
    if (homeController == null) {
      return false;
    }

    return homeController.homeNavScreenController.currentIndex == 0 &&
        homeController.homeNavScreenController.isCenterNavTabActive;
  }

  Future<void> loadInitialNearbyServicesIfNeeded() async {
    if (_hasInitialNearbyLoadTriggered) {
      return;
    }
    if (nearbyServiceCategories.isEmpty) {
      return;
    }

    _hasInitialNearbyLoadTriggered = true;
    selectedNearbyServiceCategory = nearbyServiceCategories.first;
    await getNearbyServicesFromGoogle(
      type: selectedNearbyServiceCategory.typeName,
    );
  }

  Future<bool> _ensureLocationReadyForNearbySearch() async {
    if (AppSingleton.instance.lastCurrentLocation.isSet) {
      return true;
    }

    final currentLocation = await AppMapHelper.getCurrentLocationPosition(
      showErrorDialog: false,
    );
    if (currentLocation.isSet) {
      return true;
    }

    // Some Android devices need a brief moment right after permission grant.
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final retriedLocation = await AppMapHelper.getCurrentLocationPosition(
      showErrorDialog: false,
    );
    if (retriedLocation.isSet) {
      return true;
    }

    AppHelper.showSnackBar(
      'Unable to read your location right now. Please try again.',
    );
    return false;
  }

  @override
  void onInit() async {
/*     getNearbyServiceCategories();
    nearbyServicesPagingController.addPageRequestListener(
      (pageKey) {
        getNearbyServices(currenPageIndex: pageKey);
      },
    ); */
    selectedNearbyServiceCategory = nearbyServiceCategories.first;
    super.onInit();
  }

  @override
  void onClose() {
    nearbyServicesPagingController.dispose();
    super.onClose();
  }

  static NearestSuggestionPersistantBottomSheetController? get instance {
    try {
      return Get.find<NearestSuggestionPersistantBottomSheetController>();
    } catch (_) {
      return null;
    }
  }
}
