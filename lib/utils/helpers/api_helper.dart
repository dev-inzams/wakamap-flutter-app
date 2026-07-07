import 'dart:developer';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';
import 'package:waka/models/api_responses/core_api_responses/api_list_response.dart';
import 'package:waka/models/api_responses/core_api_responses/api_response.dart';
import 'package:waka/models/enums/api/api_request_content_type.dart';
import 'package:waka/models/enums/api/api_rest_method.dart';
import 'package:waka/models/exceptions/internet_connection.dart';
import 'package:waka/models/exceptions/response_status_code.dart';
import 'package:waka/services/local_storage.dart';
import 'package:waka/ui/constants/ui_constants.dart';
import 'package:waka/ui/widgets/core_widgets/dialogs.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/helpers/helper.dart';

class APIHelper {
  static Future<void> preAPICallCheck() async {
    // `checkConnectivity()` can be stale right after returning from camera or
    // location sheets. We don't block the request on this pre-check to avoid
    // false "Network error" popups.
    try {
      await isConnectedInternet();
    } catch (_) {}
  }

  static bool isResponseStatusCodeIn200(int? statusCode) {
    try {
      return (statusCode! >= 200 && statusCode < 300);
    } catch (e) {
      return false;
    }
  }

  static bool isResponseStatusCodeIn400(int? statusCode) {
    try {
      return (statusCode! >= 400 && statusCode < 500);
    } catch (e) {
      return false;
    }
  }

  static bool isValidResponseStatusCode(int? statusCode) {
    try {
      return (statusCode! < 600);
    } catch (e) {
      return false;
    }
  }

  static bool isInvalidResponseStatusCode(int? statusCode) =>
      isValidResponseStatusCode(statusCode) == false;

  static void postAPICallCheck(Response<dynamic> response) {
    /*<-------Handling wrong response handling-------->*/
    if (response.statusCode == null) {
      throw ResponseStatusCodeException(
        statusCode: response.statusCode,
        message: 'Response code is not valid',
      );
    }
    // if (!isResponseStatusCodeIn200(response.statusCode) && !isResponseStatusCodeIn400(response.statusCode)) {
    if (isInvalidResponseStatusCode(response.statusCode)) {
      throw (
        statusCode: response.statusCode,
        message: 'Response code is not valid'
      );
    }
    final dynamic responseBody = response.body;
    if (responseBody == null) {
      throw Exception('responseBody is null');
    }
    if (responseBody is! Map<String, dynamic>) {
      throw const FormatException('Response type is not Map<String, dynamic>');
    }
  }

  static String getUserBearerToken({String? token}) {
    final localStorage = Get.find<AppLocalStorageService>();
    String loggedInUserToken = token ?? localStorage.getUserToken();
    return 'Bearer $loggedInUserToken';
  }

  static bool isUserLoggedIn() {
    final localStorage = Get.find<AppLocalStorageService>();
    return (getUserBearerToken().isNotEmpty ||
        (localStorage.getUserDetails().isNotEmpty));
  }

  static Map<String, String> getAuthHeaderMap({String? token}) {
    String loggedInUserBearerToken = getUserBearerToken(token: token);
    return {'Authorization': loggedInUserBearerToken};
  }

  static void handleExceptions(dynamic exception) {
    if (exception is InternetConnectionException) {
      log(exception.message);
    } else if (exception is SocketException) {
      log(exception.message);
    } else if (exception is FormatException) {
      log(exception.message);
    } else {
      log(exception.toString());
    }
  }

  static String getSafeString(dynamic unsafeResponseStringValue) {
    const String defaultStringValue = '';
    if (unsafeResponseStringValue == null) {
      return defaultStringValue;
    } else if (unsafeResponseStringValue is String) {
      // Now it is safe
      return unsafeResponseStringValue;
    }
    return defaultStringValue;
  }

  static List<T> getSafeList<T>(dynamic unsafeResponseListValue) {
    const List<T> defaultListValue = [];
    if (unsafeResponseListValue == null) {
      return defaultListValue;
    } else if (unsafeResponseListValue is List<T>) {
      // Now it is safe
      return unsafeResponseListValue;
    }
    return defaultListValue;
  }

  static DateTime getSafeDateTime(
    dynamic unsafeResponseDateTimeStringValue, {
    DateFormat? dateTimeFormat,
    bool isUTCTime = true,
  }) {
    final DateTime defaultDateTime = AppConstants.defaultUnsetDateTime;
    final String safeDateTimeStringValue =
        getSafeString(unsafeResponseDateTimeStringValue);
    return getDateTimeFromServerDateTimeString(
          safeDateTimeStringValue,
          dateTimeFormat: dateTimeFormat,
          isUTCTime: isUTCTime,
        ) ??
        defaultDateTime;
  }

  static int getSafeInt(
    dynamic unsafeResponseIntValue, [
    int defaultIntValue = 0,
  ]) {
    if (unsafeResponseIntValue == null) {
      return defaultIntValue;
    } else if (unsafeResponseIntValue is String) {
      return (num.tryParse(unsafeResponseIntValue) ?? defaultIntValue).toInt();
    } else if (unsafeResponseIntValue is num) {
      return unsafeResponseIntValue.toInt();
    }
    return defaultIntValue;
  }

  static double getSafeDouble(
    dynamic unsafeResponseDoubleValue, [
    double defaultDoubleValue = 0,
  ]) {
    if (unsafeResponseDoubleValue == null) {
      return defaultDoubleValue;
    } else if (unsafeResponseDoubleValue is String) {
      return (num.tryParse(unsafeResponseDoubleValue) ?? defaultDoubleValue)
          .toDouble();
    } else if (unsafeResponseDoubleValue is num) {
      return unsafeResponseDoubleValue.toDouble();
    }
    return defaultDoubleValue;
  }

  static bool? getBoolFromString(String boolAsString) {
    if (boolAsString == 'true') {
      return true;
    } else if (boolAsString == 'false') {
      return false;
    }
    return null;
  }

  static bool getSafeBool(
    dynamic unsafeResponseBoolValue, [
    bool defaultBoolValue = false,
  ]) {
    if (unsafeResponseBoolValue == null) {
      return defaultBoolValue;
    } else if (unsafeResponseBoolValue is String) {
      if (GetUtils.isBool(unsafeResponseBoolValue)) {
        return getBoolFromString(unsafeResponseBoolValue) ?? defaultBoolValue;
      }
      return defaultBoolValue;
    } else if (unsafeResponseBoolValue is bool) {
      return unsafeResponseBoolValue;
    }
    return defaultBoolValue;
  }

  static DateTime? getDateTimeFromServerDateTimeString(
    String dateTimeString, {
    DateFormat? dateTimeFormat,
    bool isUTCTime = true,
  }) {
    try {
      return (dateTimeFormat ?? AppConstants.apiDateTimeFormat)
          .parse(dateTimeString, isUTCTime)
          .toLocal();
    } catch (e) {
      return null;
    }
  }

  static String toServerDateTimeFormat(
    DateTime dateTime,
  ) =>
      AppConstants.apiDateTimeFormat.format(dateTime.toUtc());

  static bool isAPIResponseObjectSafe<T>(Object? unsafeValue) {
    if (unsafeValue is Map<String, dynamic>) {
      return true;
    }
    return false;
  }

  static Future<bool> isConnectedInternet() async {
    final connectivityResults = await (Connectivity().checkConnectivity());
    return connectivityResults.any(
      (element) => switch (element) {
        ConnectivityResult.wifi => true,
        ConnectivityResult.mobile => true,
        ConnectivityResult.vpn => true,
        _ => false
      },
    );
  }

  /// Return boolean value of shouldRetry
  static Future<bool> onError<T>({
    required APIResponse<T>? apiResponse,
    bool showError = true,
  }) async {
    if (apiResponse == null) {
      if (showError) {
        onFailure(
          'Unable to connect to server. Please check internet and API base URL.',
          title: 'Network error',
        );
      }
      return false;
    }

    if (apiResponse.statusCode == 401) {
      if (showError) {
        onFailure(
          'It seems your login session expires, Please login again for uninturrpted services. Thank you',
          title: 'Session expired',
        );
      }
      await AppHelper.clearSessionDetails();
      return false;
    }
    if (showError) {
      onFailure(
        apiResponse.errorMessage.isEmpty
            ? AppUIConstants.somethingWentWrongMessage
            : apiResponse.errorMessage,
        title: 'Error',
      );
    }
    return false;
  }

  static Future<void> onListError<T>(
    APIListResponse<T>? response, {
    void Function()? onTryRetry,
  }) async {
    if (response?.statusCode == 401) {
      onFailure(
        'It seems your login session expires, Please login again for uninturrpted services. Thank you',
        title: 'Session expired',
      );
      await AppHelper.clearSessionDetails();
      return;
    }
    onFailure(
      response?.errorMessage ?? AppUIConstants.somethingWentWrongMessage,
      title: 'Error',
    );
  }

  /*  static void onFailure(String message, [String? title]) {
    AppDialogs.showErrorDialog(
        messageText: message.isEmpty ? 'Something Went Wrong' : message,
        titleText: title);
  } */
  static void onFailure(String message, {String? title}) {
    AppDialog.showErrorDialog(
      messageText: message,
      titleText: title ?? 'Error',
    );
  }

  static APIResponse<T>? getAPIResponse<T>(
    ({
      Response<dynamic> rawResponse,
      APIResponse<T> responseModel
    })? apiResponse,
  ) {
    final responseModel = apiResponse?.responseModel;
    final rawResponse = apiResponse?.rawResponse;
    responseModel?.statusCode = rawResponse?.statusCode ?? -1;
    return responseModel;
  }

  static APIListResponse<T>? getAPIListResponse<T>(
    ({
      Response<dynamic> rawResponse,
      APIListResponse<T> responseModel
    })? apiResponse,
  ) {
    final responseModel = apiResponse?.responseModel;
    final rawResponse = apiResponse?.rawResponse;
    responseModel?.statusCode = rawResponse?.statusCode ?? -1;
    return responseModel;
  }

  static Future<Response<dynamic>> requestGetMethodAsURLEncoded({
    required String url,
    Map<String, dynamic>? queries,
    Map<String, String>? headers,
    required GetHttpClient apiClient,
  }) async =>
      await apiClient.get(
        url,
        query: queries,
        contentType: APIRequestContentType.urlEncoded.stringValue,
        headers: headers,
      );

  static Future<Response<dynamic>> requestPostMethodAsURLEncoded({
    required String url,
    Map<String, dynamic>? queries,
    required dynamic requestBody,
    Map<String, String>? headers,
    required GetHttpClient apiClient,
  }) async =>
      await apiClient.post(
        url,
        query: queries,
        body: requestBody,
        contentType: APIRequestContentType.urlEncoded.stringValue,
        headers: headers,
      );
  static Future<Response<dynamic>> requestPatchMethodAsURLEncoded({
    required String url,
    Map<String, dynamic>? queries,
    required dynamic requestBody,
    Map<String, String>? headers,
    required GetHttpClient apiClient,
  }) async =>
      await apiClient.patch(
        url,
        query: queries,
        body: requestBody,
        contentType: APIRequestContentType.urlEncoded.stringValue,
        headers: headers,
      );
  static Future<Response<dynamic>> requestDeleteMethodAsURLEncoded({
    required String url,
    Map<String, dynamic>? queries,
    Map<String, String>? headers,
    required GetHttpClient apiClient,
  }) async =>
      await apiClient.delete(
        url,
        query: queries,
        contentType: APIRequestContentType.urlEncoded.stringValue,
        headers: headers,
      );

  static Future<Response<dynamic>> requestGetMethodAsJSONEncoded({
    required String url,
    Map<String, dynamic>? queries,
    Map<String, String>? headers,
    required GetHttpClient apiClient,
  }) async =>
      await apiClient.get(
        url,
        query: queries,
        contentType: APIRequestContentType.json.stringValue,
        headers: headers,
      );

  static Future<Response<dynamic>> requestPostMethodAsJSONEncoded({
    required String url,
    Map<String, dynamic>? queries,
    required dynamic requestBody,
    Map<String, String>? headers,
    required GetHttpClient apiClient,
  }) async =>
      await apiClient.post(
        url,
        query: queries,
        body: requestBody,
        contentType: APIRequestContentType.json.stringValue,
        headers: headers,
      );

  static Future<Response<dynamic>> requestPatchMethodAsJSONEncoded({
    required String url,
    Map<String, dynamic>? queries,
    required dynamic requestBody,
    Map<String, String>? headers,
    required GetHttpClient apiClient,
  }) async =>
      await apiClient.patch(
        url,
        query: queries,
        body: requestBody,
        contentType: APIRequestContentType.json.stringValue,
        headers: headers,
      );
  static Future<Response<dynamic>> requestDeleteMethodAsJSONEncoded({
    required String url,
    Map<String, dynamic>? queries,
    Map<String, String>? headers,
    required GetHttpClient apiClient,
  }) async =>
      await apiClient.delete(
        url,
        query: queries,
        contentType: APIRequestContentType.json.stringValue,
        headers: headers,
      );

  static Future<Response<dynamic>> requestPostMethodAsFormData({
    required String url,
    Map<String, dynamic>? queries,
    required FormData requestBody,
    Map<String, String>? headers,
    required GetHttpClient apiClient,
  }) async =>
      await apiClient.post(
        url,
        query: queries,
        body: requestBody,
        contentType: APIRequestContentType.formData.stringValue,
        headers: headers,
      );

  static Future<Response<dynamic>> requestPatchMethodAsFormData({
    required String url,
    Map<String, dynamic>? queries,
    required FormData requestBody,
    Map<String, String>? headers,
    required GetHttpClient apiClient,
  }) async =>
      await apiClient.patch(
        url,
        query: queries,
        body: requestBody,
        contentType: APIRequestContentType.formData.stringValue,
        headers: headers,
      );

  static Future<({T responseModel, Response<dynamic> rawResponse})?>
      _callBaseAPIMethod<T>({
    required Future<Response<dynamic>> Function() callAPIMethod,
    required T Function(Response<dynamic> response) parseResponseToModel,
  }) async {
    try {
      await preAPICallCheck();
      final response = await callAPIMethod();
      postAPICallCheck(response);
      return (
        responseModel: parseResponseToModel(response),
        rawResponse: response
      );
    } catch (exception) {
      handleExceptions(exception);
      return null;
    }
  }

  static Future<({T responseModel, Response<dynamic> rawResponse})?>
      callAPIMethodJSONOrURLEncoded<T>({
    required APIRESTMethod method,
    required String url,
    required GetHttpClient apiClient,
    required T Function(Response<dynamic> response) parseResponseToModel,
    Map<String, dynamic>? body,
    Map<String, String>? queries,
    Map<String, String>? headers,
    APIRequestContentType contentType = APIRequestContentType.json,
  }) async =>
          _callBaseAPIMethod(
            callAPIMethod: () async => switch (method) {
              APIRESTMethod.getMethod => switch (contentType) {
                  APIRequestContentType.json =>
                    await requestGetMethodAsJSONEncoded(
                      url: url,
                      queries: queries,
                      headers: headers,
                      apiClient: apiClient,
                    ),
                  APIRequestContentType.urlEncoded =>
                    await requestGetMethodAsURLEncoded(
                      url: url,
                      queries: queries,
                      headers: headers,
                      apiClient: apiClient,
                    ),
                  _ => await requestGetMethodAsJSONEncoded(
                      url: url,
                      queries: queries,
                      headers: headers,
                      apiClient: apiClient,
                    ),
                },
              APIRESTMethod.postMethod => switch (contentType) {
                  APIRequestContentType.json =>
                    await requestPostMethodAsJSONEncoded(
                      url: url,
                      requestBody: body,
                      queries: queries,
                      headers: headers,
                      apiClient: apiClient,
                    ),
                  APIRequestContentType.urlEncoded =>
                    await requestPostMethodAsURLEncoded(
                      url: url,
                      requestBody: body,
                      queries: queries,
                      headers: headers,
                      apiClient: apiClient,
                    ),
                  _ => await requestPostMethodAsJSONEncoded(
                      url: url,
                      requestBody: body,
                      queries: queries,
                      headers: headers,
                      apiClient: apiClient,
                    ),
                },
              APIRESTMethod.patchMethod => switch (contentType) {
                  APIRequestContentType.json =>
                    await requestPatchMethodAsJSONEncoded(
                      url: url,
                      requestBody: body,
                      queries: queries,
                      headers: headers,
                      apiClient: apiClient,
                    ),
                  APIRequestContentType.urlEncoded =>
                    await requestPatchMethodAsURLEncoded(
                      url: url,
                      requestBody: body,
                      queries: queries,
                      headers: headers,
                      apiClient: apiClient,
                    ),
                  _ => await requestPatchMethodAsJSONEncoded(
                      url: url,
                      requestBody: body,
                      queries: queries,
                      headers: headers,
                      apiClient: apiClient,
                    ),
                },
              APIRESTMethod.deleteMethod => switch (contentType) {
                  APIRequestContentType.json =>
                    await requestDeleteMethodAsJSONEncoded(
                      url: url,
                      queries: queries,
                      headers: headers,
                      apiClient: apiClient,
                    ),
                  APIRequestContentType.urlEncoded =>
                    await requestDeleteMethodAsURLEncoded(
                      url: url,
                      queries: queries,
                      headers: headers,
                      apiClient: apiClient,
                    ),
                  _ => await requestDeleteMethodAsJSONEncoded(
                      url: url,
                      queries: queries,
                      headers: headers,
                      apiClient: apiClient,
                    ),
                },
            },
            parseResponseToModel: parseResponseToModel,
          );

  static Future<({T responseModel, Response<dynamic> rawResponse})?>
      callPostOrPatchAPIMethodFormDataEncoded<T>({
    required APIRESTMethod method,
    required String url,
    required GetHttpClient apiClient,
    required T Function(Response<dynamic> response) parseResponseToModel,
    required FormData body,
    Map<String, String>? queries,
    Map<String, String>? headers,
  }) async =>
          _callBaseAPIMethod(
            callAPIMethod: () async => switch (method) {
              APIRESTMethod.postMethod => await requestPostMethodAsFormData(
                  url: url,
                  requestBody: body,
                  queries: queries,
                  headers: headers,
                  apiClient: apiClient,
                ),
              APIRESTMethod.patchMethod => await requestPatchMethodAsFormData(
                  url: url,
                  requestBody: body,
                  queries: queries,
                  headers: headers,
                  apiClient: apiClient,
                ),
              _ => await requestPostMethodAsFormData(
                  url: url,
                  requestBody: body,
                  queries: queries,
                  headers: headers,
                  apiClient: apiClient,
                )
            },
            parseResponseToModel: parseResponseToModel,
          );
}
