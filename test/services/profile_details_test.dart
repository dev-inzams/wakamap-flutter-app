import 'package:flutter_test/flutter_test.dart';
import 'package:waka/models/profile_details.dart';
import 'package:waka/utils/constants/constants.dart';

void main() {
  test('profile image keeps absolute urls unchanged', () {
    final profile = ProfileDetails.getSafeObject({
      '_id': '1',
      'name': 'Amina',
      'image': 'https://cdn.example.com/profile.jpg',
    });

    expect(profile.image, 'https://cdn.example.com/profile.jpg');
  });

  test('profile image normalizes relative urls to app base url', () {
    final profile = ProfileDetails.getSafeObject({
      '_id': '1',
      'name': 'Amina',
      'image': 'storage/profile.jpg',
    });

    expect(profile.image, '${AppConstants.appBaseURL}/storage/profile.jpg');
  });
}
