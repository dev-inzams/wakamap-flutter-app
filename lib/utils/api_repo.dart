import 'package:get/get_connect/http/src/multipart/form_data.dart';
import 'package:waka/models/api_responses/advertise_details/advertise_details.dart';
import 'package:waka/models/api_responses/core_api_responses/api_error_details_response.dart';
import 'package:waka/models/api_responses/core_api_responses/api_list_response.dart';
import 'package:waka/models/api_responses/core_api_responses/api_response.dart';
import 'package:waka/models/api_responses/core_api_responses/paginated_data_response.dart';
import 'package:waka/models/api_responses/election_booth_details.dart';
import 'package:waka/models/api_responses/forget_password_otp_verified_response.dart';
import 'package:waka/models/api_responses/generate_place_code_result.dart';
import 'package:waka/models/api_responses/inec_option.dart';
import 'package:waka/models/api_responses/login_response.dart';
import 'package:waka/models/api_responses/nearby_service.dart';
import 'package:waka/models/api_responses/nearby_service_details.dart';
import 'package:waka/models/api_responses/notification_details.dart';
import 'package:waka/models/api_responses/otp_request_response.dart';
import 'package:waka/models/api_responses/place_code_decoded_result.dart';
import 'package:waka/models/api_responses/settings_details.dart';
import 'package:waka/models/api_responses/signup_response.dart';
import 'package:waka/models/api_responses/single_image_upload_response.dart';
import 'package:waka/models/enums/api/api_request_content_type.dart';
import 'package:waka/models/enums/api/api_rest_method.dart';
import 'package:waka/models/profile_details.dart';
import 'package:waka/services/mobile_data_cache.dart';
import 'package:waka/utils/api_client.dart';
import 'package:waka/utils/helpers/api_helper.dart';

class APIRepo {
  static const Duration _stableListCacheTtl = Duration(minutes: 30);

  static Future<APIResponse<LoginReponse>?> login({
    required Map<String, dynamic> requestBody,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.postMethod,
      url: '/user/login',
      apiClient: APIClient.instance.apiClient,
      body: requestBody,
      contentType: APIRequestContentType.json,
      parseResponseToModel: (response) =>
          APIResponse<LoginReponse>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: LoginReponse.empty(),
        dataFromJson: LoginReponse.getSafeObject,
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<OTPRequestResponse>?> otpRequest({
    required Map<String, dynamic> requestBody,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.postMethod,
      url: '/otp/send',
      apiClient: APIClient.instance.apiClient,
      body: requestBody,
      contentType: APIRequestContentType.json,
      parseResponseToModel: (response) =>
          APIResponse<OTPRequestResponse>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: OTPRequestResponse(),
        dataFromJson: OTPRequestResponse.getSafeObject,
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<OTPRequestResponse>?> forgetPasswordOtpRequest({
    required Map<String, dynamic> requestBody,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.postMethod,
      url: '/otp/forget-password/send-otp',
      apiClient: APIClient.instance.apiClient,
      body: requestBody,
      contentType: APIRequestContentType.json,
      parseResponseToModel: (response) =>
          APIResponse<OTPRequestResponse>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: OTPRequestResponse(),
        dataFromJson: OTPRequestResponse.getSafeObject,
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<SignupResponse>?> signup({
    required Map<String, dynamic> requestBody,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.postMethod,
      url: '/user/registration',
      apiClient: APIClient.instance.apiClient,
      body: requestBody,
      contentType: APIRequestContentType.json,
      parseResponseToModel: (response) =>
          APIResponse<SignupResponse>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: SignupResponse(),
        dataFromJson: SignupResponse.getSafeObject,
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<ForgetPasswordOtpVerifiedResponse>?>
      forgetPasswordOtpVerify({
    required Map<String, dynamic> requestBody,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.postMethod,
      url: '/otp/verify',
      apiClient: APIClient.instance.apiClient,
      body: requestBody,
      contentType: APIRequestContentType.json,
      parseResponseToModel: (response) =>
          APIResponse<ForgetPasswordOtpVerifiedResponse>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: ForgetPasswordOtpVerifiedResponse(),
        dataFromJson: ForgetPasswordOtpVerifiedResponse.getSafeObject,
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<void>?> setNewPassword({
    required Map<String, dynamic> requestBody,
    required String token,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.postMethod,
      url: '/user/password-update',
      apiClient: APIClient.instance.apiClient,
      body: requestBody,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(token: token),
      parseResponseToModel: (response) => APIResponse<void>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: null,
        dataFromJson: (data) {},
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<ProfileDetails>?> getProfileDetails() async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.getMethod,
      url: '/user/profile',
      apiClient: APIClient.instance.apiClient,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) =>
          APIResponse<ProfileDetails>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: ProfileDetails.empty(),
        dataFromJson: ProfileDetails.getSafeObject,
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<void>?> syncFcmToken({
    required String fcmToken,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.postMethod,
      url: '/user/fcm-token',
      apiClient: APIClient.instance.apiClient,
      body: {
        'fcm_token': fcmToken,
      },
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) => APIResponse<void>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: null,
        dataFromJson: (data) {},
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<void>?> removeFcmToken({
    required String fcmToken,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.postMethod,
      url: '/user/fcm-token/remove',
      apiClient: APIClient.instance.apiClient,
      body: {
        'fcm_token': fcmToken,
      },
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) => APIResponse<void>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: null,
        dataFromJson: (data) {},
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIListResponse<NearbyService>?> getNearbyServiceCategories({
    Map<String, String>? queries,
  }) async {
    APIListResponse<NearbyService>? networkResponse;
    final data = await MobileDataCache.remember<List<NearbyService>>(
      key: 'mobile_cache:service_categories:v1',
      ttl: _stableListCacheTtl,
      decode: (json) => APIHelper.getSafeList<dynamic>(json)
          .map(NearbyService.getSafeObject)
          .where((item) => item.id.isNotEmpty)
          .toList(),
      encode: (value) => value.map((item) => item.toJson()).toList(),
      shouldCache: (value) => value.isNotEmpty,
      load: () async {
        final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
          queries: queries,
          method: APIRESTMethod.getMethod,
          url: '/service/category/list',
          apiClient: APIClient.instance.apiClient,
          contentType: APIRequestContentType.json,
          headers: APIHelper.getAuthHeaderMap(),
          parseResponseToModel: (response) =>
              APIListResponse<NearbyService>.getSafeObject(
            unsafeObject: response.body,
            dataFromJson: NearbyService.getSafeObject,
          ),
        );
        networkResponse = APIHelper.getAPIListResponse(apiResponse);
        return networkResponse?.error == false ? networkResponse!.data : null;
      },
    );

    if (data == null) {
      return networkResponse;
    }
    return APIListResponse<NearbyService>(
      success: true,
      statusCode: 200,
      message: 'Service categories loaded',
      errorDetails: APIErrorDetails(),
      data: data,
    );
  }

  static Future<APIResponse<PaginatedDataResponse<NearbyServiceDetails>>?>
      getNearbyServices({Map<String, String>? queries}) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.getMethod,
      url: '/service/list',
      queries: queries,
      apiClient: APIClient.instance.apiClient,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) => APIResponse<
          PaginatedDataResponse<NearbyServiceDetails>>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: PaginatedDataResponse.empty(),
        dataFromJson: (data) => PaginatedDataResponse.getSafeObject(
          data,
          docFromJson: NearbyServiceDetails.getSafeObject,
        ),
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<NearbyServiceDetails>?> getNearbyServiceDetails({
    Map<String, String>? queries,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.getMethod,
      url: '/service/list',
      queries: queries,
      apiClient: APIClient.instance.apiClient,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) =>
          APIResponse<NearbyServiceDetails>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: NearbyServiceDetails.empty(),
        dataFromJson: NearbyServiceDetails.getSafeObject,
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<PaginatedDataResponse<AppNotificationDetails>>?>
      getNotifications({Map<String, String>? queries}) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.getMethod,
      url: '/notification/list',
      queries: queries,
      apiClient: APIClient.instance.apiClient,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) => APIResponse<
          PaginatedDataResponse<AppNotificationDetails>>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: PaginatedDataResponse.empty(),
        dataFromJson: (data) => PaginatedDataResponse.getSafeObject(
          data,
          docFromJson: AppNotificationDetails.getSafeObject,
        ),
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<PaginatedDataResponse<ElectionBoothDetails>>?>
      getElectionBooths({Map<String, String>? queries}) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.getMethod,
      url: '/booth/list',
      queries: queries,
      apiClient: APIClient.instance.apiClient,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) => APIResponse<
          PaginatedDataResponse<ElectionBoothDetails>>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: PaginatedDataResponse.empty(),
        dataFromJson: (data) => PaginatedDataResponse.getSafeObject(
          data,
          docFromJson: ElectionBoothDetails.getSafeObject,
        ),
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<List<InecOption>>?> getInecLgas({
    required String stateId,
  }) =>
      _getCachedInecOptions(
        cacheKey: 'mobile_cache:inec:lgas:$stateId',
        url: '/booth/inec/lgas',
        queries: {'state_id': stateId},
      );

  static Future<APIResponse<List<InecOption>>?> getInecWards({
    required String lgaId,
  }) =>
      _getCachedInecOptions(
        cacheKey: 'mobile_cache:inec:wards:$lgaId',
        url: '/booth/inec/wards',
        queries: {'lga_id': lgaId},
      );

  static Future<APIResponse<List<InecOption>>?> getInecPollingUnits({
    required String wardId,
  }) =>
      _getCachedInecOptions(
        cacheKey: 'mobile_cache:inec:polling_units:$wardId',
        url: '/booth/inec/pus',
        queries: {'ward_id': wardId},
      );

  static Future<APIResponse<List<InecOption>>?> _getCachedInecOptions({
    required String cacheKey,
    required String url,
    required Map<String, String> queries,
  }) async {
    APIResponse<List<InecOption>>? networkResponse;
    final data = await MobileDataCache.remember<List<InecOption>>(
      key: cacheKey,
      ttl: _stableListCacheTtl,
      decode: (json) => APIHelper.getSafeList<dynamic>(json)
          .map(InecOption.getSafeObject)
          .where((item) => item.isNotEmpty)
          .toList(),
      encode: (value) => value.map((item) => item.toJson()).toList(),
      shouldCache: (value) => value.isNotEmpty,
      load: () async {
        final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
          method: APIRESTMethod.getMethod,
          url: url,
          queries: queries,
          apiClient: APIClient.instance.apiClient,
          contentType: APIRequestContentType.json,
          headers: APIHelper.getAuthHeaderMap(),
          parseResponseToModel: (response) =>
              APIResponse<List<InecOption>>.getSafeObject(
            unsafeObject: response.body,
            emptyObject: const [],
            dataFromJson: (data) => APIHelper.getSafeList<dynamic>(data)
                .map(InecOption.getSafeObject)
                .where((item) => item.isNotEmpty)
                .toList(),
          ),
        );
        networkResponse = APIHelper.getAPIResponse(apiResponse);
        return networkResponse?.error == false ? networkResponse!.data : null;
      },
    );

    if (data == null) {
      return networkResponse;
    }
    return APIResponse<List<InecOption>>(
      success: true,
      statusCode: 200,
      message: 'Polling data loaded',
      errorDetails: APIErrorDetails(),
      data: data,
    );
  }

  static Future<APIResponse<void>?> verifyPollingResultCode({
    required Map<String, dynamic> requestBody,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.postMethod,
      url: '/booth/polling-result/verify-code',
      apiClient: APIClient.instance.apiClient,
      body: requestBody,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) => APIResponse<void>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: null,
        dataFromJson: (data) {},
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<void>?> submitPollingResult({
    required Map<String, dynamic> requestBody,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.postMethod,
      url: '/booth/polling-result/submit',
      apiClient: APIClient.instance.apiClient,
      body: requestBody,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) => APIResponse<void>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: null,
        dataFromJson: (data) {},
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<SettingsDetails>?> getSiteSettings() async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.getMethod,
      url: '/settings/site',
      apiClient: APIClient.instance.apiClient,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) =>
          APIResponse<SettingsDetails>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: SettingsDetails(),
        dataFromJson: SettingsDetails.getSafeObject,
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<void>?> readNotification({
    Map<String, dynamic>? body,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.postMethod,
      url: '/notification/mark-as-read',
      body: body,
      apiClient: APIClient.instance.apiClient,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) => APIResponse<void>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: null,
        dataFromJson: (data) {},
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<AdvertiseDetails>?> getAdvertisement() async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.getMethod,
      url: '/ad/view',
      apiClient: APIClient.instance.apiClient,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) =>
          APIResponse<AdvertiseDetails>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: AdvertiseDetails.empty(),
        dataFromJson: AdvertiseDetails.getSafeObject,
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<ProfileDetails>?> updateProfile({
    required Map<String, dynamic> requestBody,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.patchMethod,
      url: '/user/profile',
      apiClient: APIClient.instance.apiClient,
      body: requestBody,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) =>
          APIResponse<ProfileDetails>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: ProfileDetails.empty(),
        dataFromJson: ProfileDetails.getSafeObject,
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<SingleImageUploadResponse>?> uploadSingleImage({
    required FormData requestBody,
  }) async {
    final apiResponse = await APIHelper.callPostOrPatchAPIMethodFormDataEncoded(
      method: APIRESTMethod.postMethod,
      url: '/file/single-file-upload',
      apiClient: APIClient.instance.uploadClient,
      body: requestBody,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) =>
          APIResponse<SingleImageUploadResponse>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: SingleImageUploadResponse(),
        dataFromJson: SingleImageUploadResponse.getSafeObject,
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<PlaceCodeDecodedResult>?> decodePlaceCode({
    required Map<String, dynamic> requestBody,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.postMethod,
      url: '/user/connect/decode-place-code',
      apiClient: APIClient.instance.apiClient,
      body: requestBody,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) =>
          APIResponse<PlaceCodeDecodedResult>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: PlaceCodeDecodedResult(),
        dataFromJson: PlaceCodeDecodedResult.getSafeObject,
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }

  static Future<APIResponse<GeneratePlaceCodeResult>?> generatePlaceCode({
    required Map<String, dynamic> requestBody,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.postMethod,
      url: '/user/generate-place-code',
      apiClient: APIClient.instance.apiClient,
      body: requestBody,
      contentType: APIRequestContentType.json,
      headers: APIHelper.getAuthHeaderMap(),
      parseResponseToModel: (response) =>
          APIResponse<GeneratePlaceCodeResult>.getSafeObject(
        unsafeObject: response.body,
        emptyObject: GeneratePlaceCodeResult(),
        dataFromJson: GeneratePlaceCodeResult.getSafeObject,
      ),
    );
    return APIHelper.getAPIResponse(apiResponse);
  }
}
