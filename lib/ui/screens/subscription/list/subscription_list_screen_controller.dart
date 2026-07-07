import 'package:get/get.dart';

class SubscriptionListScreenController extends GetxController {
  Map<String, dynamic> selectedPlan = const {};

  List<Map<String, dynamic>> plans = [
    {
      'id': 0,
      'name': 'Free',
      'details': 'Awoof / check all awoof features',
      'amount': 0,
      'services': [
        {
          'name': 'GPS system',
          'is_enabled': true,
        },
        {
          'name': 'Route Plan',
          'is_enabled': true,
        },
        {
          'name': 'Go slow update',
          'is_enabled': true,
        },
        {
          'name': 'Connect wit place code',
          'is_enabled': false,
        },
        {
          'name': 'My Place Code',
          'is_enabled': false,
        },
        {
          'name': 'Update all feature as per premium user',
          'is_enabled': false,
        },
      ],
    },
    {
      'id': 1,
      'name': 'Monthly',
      'details': '₦16 / Month/ Member',
      'amount': 16,
      'services': [
        {
          'name': 'GPS system',
          'is_enabled': true,
        },
        {
          'name': 'Route Plan',
          'is_enabled': true,
        },
        {
          'name': 'Go slow update',
          'is_enabled': true,
        },
        {
          'name': 'Connect wit place code',
          'is_enabled': true,
        },
        {
          'name': 'My Place Code',
          'is_enabled': true,
        },
        {
          'name': 'Update all feature as per premium user',
          'is_enabled': true,
        },
      ],
    }
  ];

  bool get isFree => (selectedPlan['amount'] ?? -1) == 0;

  void onPlanItemTap(Map<String, dynamic> item) {
    selectedPlan = item;
    update();
  }

  void onPayNowButtonTap() {}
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
