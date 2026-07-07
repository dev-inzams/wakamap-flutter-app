import 'package:waka/utils/helpers/api_helper.dart';

class InecOption {
  String id;
  String name;

  InecOption({
    this.id = '',
    this.name = '',
  });

  factory InecOption.fromJson(Map<String, dynamic> json) => InecOption(
        id: APIHelper.getSafeString(json['id']),
        name: APIHelper.getSafeString(json['name']),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
      };

  factory InecOption.getSafeObject(dynamic unsafeResponseValue) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? InecOption.fromJson(unsafeResponseValue as Map<String, dynamic>)
          : InecOption();

  bool get isNotEmpty => id.isNotEmpty && name.isNotEmpty;
}
