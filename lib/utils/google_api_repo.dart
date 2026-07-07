import 'package:waka/models/api_responses/google_map_poly_lines_response.dart';
import 'package:waka/models/api_responses/google_nearby_places.dart';
import 'package:waka/models/api_responses/place_prediction/prediction.dart';
import 'package:waka/models/enums/api/api_request_content_type.dart';
import 'package:waka/models/enums/api/api_rest_method.dart';
import 'package:waka/utils/api_client.dart';
import 'package:waka/utils/helpers/api_helper.dart';

class GoogleAPIRepo {
  static Future<PlacesAutocompleteResponse?> placeQueryAutoComplete({
    required Map<String, String> queries,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.getMethod,
      url: '/maps/api/place/queryautocomplete/json',
      apiClient: APIClient.instance.googleMapsAPIClient,
      queries: queries,
      contentType: APIRequestContentType.json,
      parseResponseToModel: (response) => PlacesAutocompleteResponse.fromJson(
        response.body,
      ),
    );
    final responseModel = apiResponse?.responseModel;
    return responseModel;
  }

  static Future<dynamic> getPlaceDetails({
    required Map<String, String> queries,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.getMethod,
      url: '/maps/api/place/details/json',
      apiClient: APIClient.instance.googleMapsAPIClient,
      queries: queries,
      contentType: APIRequestContentType.json,
      parseResponseToModel: (response) => response.body,
    );
    final responseModel = apiResponse?.responseModel;
    return responseModel;
  }

  static Future<dynamic> reverseGeocoding({
    required Map<String, String> queries,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.getMethod,
      url: '/maps/api/geocode/json',
      apiClient: APIClient.instance.googleMapsAPIClient,
      queries: queries,
      contentType: APIRequestContentType.json,
      parseResponseToModel: (response) => response.body,
    );
    final responseModel = apiResponse?.responseModel;
    return responseModel;
  }

  static Future<GoogleMapPolyLinesResponse?> getRoutePolyLine({
    required Map<String, String> queries,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.getMethod,
      url: '/maps/api/directions/json',
      apiClient: APIClient.instance.googleMapsAPIClient,
      queries: queries,
      contentType: APIRequestContentType.json,
      parseResponseToModel: (response) =>
          GoogleMapPolyLinesResponse.getSafeObject(
        response.body,
      ),
    );
    final responseModel = apiResponse?.responseModel;
    return responseModel;
  }

  static Future<GoogleNearbyPlaces?> getNearbyPlaces({
    required Map<String, String> queries,
  }) async {
    final apiResponse = await APIHelper.callAPIMethodJSONOrURLEncoded(
      method: APIRESTMethod.getMethod,
      url: '/maps/api/place/nearbysearch/json',
      apiClient: APIClient.instance.googleMapsAPIClient,
      queries: queries,
      contentType: APIRequestContentType.json,
      parseResponseToModel: (response) => GoogleNearbyPlaces.getSafeObject(
        response.body,
      ),
    );
    final responseModel = apiResponse?.responseModel;
    return responseModel;
  }
}
