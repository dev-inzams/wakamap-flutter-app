import 'package:waka/models/api_responses/commons/location_position.dart';
import 'package:waka/utils/helpers/api_helper.dart';

class ElectionBoothDetails {
  String id;
  String boothName;
  String boothCode;
  String constituencyName;
  String wardNumber;
  String addressLine;
  String landmark;
  String city;
  String state;
  String postalCode;
  String country;
  LocationPosition position;
  String contactPerson;
  String contactPhone;
  String contactEmail;
  String whatsapp;
  String facebookPage;
  int voterCapacity;
  String openingTime;
  String closingTime;
  String accessibilityNotes;
  String notes;
  double distanceKm;

  ElectionBoothDetails({
    this.id = '',
    this.boothName = '',
    this.boothCode = '',
    this.constituencyName = '',
    this.wardNumber = '',
    this.addressLine = '',
    this.landmark = '',
    this.city = '',
    this.state = '',
    this.postalCode = '',
    this.country = '',
    LocationPosition? position,
    this.contactPerson = '',
    this.contactPhone = '',
    this.contactEmail = '',
    this.whatsapp = '',
    this.facebookPage = '',
    this.voterCapacity = 0,
    this.openingTime = '',
    this.closingTime = '',
    this.accessibilityNotes = '',
    this.notes = '',
    this.distanceKm = -1,
  }) : position = position ?? LocationPosition();

  factory ElectionBoothDetails.fromJson(Map<String, dynamic> json) {
    return ElectionBoothDetails(
      id: APIHelper.getSafeString(json['_id']),
      boothName: APIHelper.getSafeString(json['booth_name']),
      boothCode: APIHelper.getSafeString(json['booth_code']),
      constituencyName: APIHelper.getSafeString(json['constituency_name']),
      wardNumber: APIHelper.getSafeString(json['ward_number']),
      addressLine: APIHelper.getSafeString(json['address_line']),
      landmark: APIHelper.getSafeString(json['landmark']),
      city: APIHelper.getSafeString(json['city']),
      state: APIHelper.getSafeString(json['state']),
      postalCode: APIHelper.getSafeString(json['postal_code']),
      country: APIHelper.getSafeString(json['country']),
      position: LocationPosition.getSafeObject(json['position']),
      contactPerson: APIHelper.getSafeString(json['contact_person']),
      contactPhone: APIHelper.getSafeString(json['contact_phone']),
      contactEmail: APIHelper.getSafeString(json['contact_email']),
      whatsapp: APIHelper.getSafeString(json['whatsapp']),
      facebookPage: APIHelper.getSafeString(json['facebook_page']),
      voterCapacity: APIHelper.getSafeInt(json['voter_capacity']),
      openingTime: APIHelper.getSafeString(json['opening_time']),
      closingTime: APIHelper.getSafeString(json['closing_time']),
      accessibilityNotes: APIHelper.getSafeString(json['accessibility_notes']),
      notes: APIHelper.getSafeString(json['notes']),
      distanceKm: APIHelper.getSafeDouble(json['distance_km'], -1),
    );
  }

  Map<String, dynamic> toJson() => {
        '_id': id,
        'booth_name': boothName,
        'booth_code': boothCode,
        'constituency_name': constituencyName,
        'ward_number': wardNumber,
        'address_line': addressLine,
        'landmark': landmark,
        'city': city,
        'state': state,
        'postal_code': postalCode,
        'country': country,
        'position': position.toJson(),
        'contact_person': contactPerson,
        'contact_phone': contactPhone,
        'contact_email': contactEmail,
        'whatsapp': whatsapp,
        'facebook_page': facebookPage,
        'voter_capacity': voterCapacity,
        'opening_time': openingTime,
        'closing_time': closingTime,
        'accessibility_notes': accessibilityNotes,
        'notes': notes,
        'distance_km': distanceKm,
      };

  factory ElectionBoothDetails.getSafeObject(
    dynamic unsafeResponseValue,
  ) =>
      APIHelper.isAPIResponseObjectSafe(unsafeResponseValue)
          ? ElectionBoothDetails.fromJson(
              unsafeResponseValue as Map<String, dynamic>,
            )
          : ElectionBoothDetails();

  bool get hasDistance => distanceKm >= 0;

  ElectionBoothDetails copyWith({
    double? distanceKm,
  }) {
    return ElectionBoothDetails(
      id: id,
      boothName: boothName,
      boothCode: boothCode,
      constituencyName: constituencyName,
      wardNumber: wardNumber,
      addressLine: addressLine,
      landmark: landmark,
      city: city,
      state: state,
      postalCode: postalCode,
      country: country,
      position: position,
      contactPerson: contactPerson,
      contactPhone: contactPhone,
      contactEmail: contactEmail,
      whatsapp: whatsapp,
      facebookPage: facebookPage,
      voterCapacity: voterCapacity,
      openingTime: openingTime,
      closingTime: closingTime,
      accessibilityNotes: accessibilityNotes,
      notes: notes,
      distanceKm: distanceKm ?? this.distanceKm,
    );
  }
}
