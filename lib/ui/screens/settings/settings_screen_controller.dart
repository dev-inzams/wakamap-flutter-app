import 'package:get/get.dart';

class SettingsScreenController extends GetxController {
  bool _notificationSwitch = true;
  bool get notificationSwitch => _notificationSwitch;
  set notificationSwitch(bool value) {
    _notificationSwitch = value;
    update();
  }

  String _selectedLanguageName = 'Pidgin';
  String get selectedLanguageName => _selectedLanguageName;
  set selectedLanguageName(String value) {
    _selectedLanguageName = value;
    update();
  }

  List<String> languages = ['Pidgin'];
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }
}
