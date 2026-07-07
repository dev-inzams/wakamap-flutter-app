import 'package:waka/utils/helpers/api_helper.dart';

class GeneratePlaceCodeResult {
  String placeCode;
  String shareUrl;

  GeneratePlaceCodeResult({
    this.placeCode = '',
    this.shareUrl = '',
  });

  factory GeneratePlaceCodeResult.fromJson(Map<String, dynamic> json) {
    return GeneratePlaceCodeResult(
      placeCode: APIHelper.getSafeString(json['placeCode']),
      shareUrl: APIHelper.getSafeString(json['shareUrl']),
    );
  }

  Map<String, dynamic> toJson() => {
        'placeCode': placeCode,
        'shareUrl': shareUrl,
      };
  factory GeneratePlaceCodeResult.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? GeneratePlaceCodeResult.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : GeneratePlaceCodeResult();
  bool get isEmpty => placeCode.isEmpty;
}
