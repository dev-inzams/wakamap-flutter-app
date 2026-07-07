import 'package:waka/utils/constants/constants.dart';

enum APIRequestContentType {
  json(AppConstants.apiContentTypeJSON),
  urlEncoded(AppConstants.apiContentTypeFormURLEncoded),
  formData(AppConstants.apiContentTypeFormData);

  final String stringValue;
  const APIRequestContentType(this.stringValue);
}
