import 'package:get/get.dart';
import 'package:waka/ui/screens/connect_map/connect_map_screen.dart';
import 'package:waka/ui/screens/forget_password/forget_password_screen.dart';
import 'package:waka/ui/screens/home_navigator/home_navigator_screen.dart';
import 'package:waka/ui/screens/home_navigator/notification/notification_screen.dart';
import 'package:waka/ui/screens/image_zoom/image_zoom.dart';
import 'package:waka/ui/screens/intro/intro_screen.dart';
import 'package:waka/ui/screens/login/login_screen.dart';
import 'package:waka/ui/screens/otp/otp_screen.dart';
import 'package:waka/ui/screens/profile/profile_screen.dart';
import 'package:waka/ui/screens/set_new_password/set_new_password_screen.dart';
import 'package:waka/ui/screens/settings/settings_screen.dart';
import 'package:waka/ui/screens/signup/signup_screen.dart';
import 'package:waka/ui/screens/splash/splash_screen.dart';
import 'package:waka/ui/screens/subscription/list/subscription_list_screen.dart';
import 'package:waka/ui/screens/turn_by_turn_map_navigation/turn_by_turn_map_navigation_screen.dart';
import 'package:waka/ui/screens/unknown_screen.dart';

class AppRoutes {
  static const String splash = '/splash-screen';
  static const String intro = '/intro';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String homeNavigator = '/home-navigator';
  static const String forgetPassword = '/forget-password';
  static const String setNewPassword = '/set-new-password';
  static const String otp = '/otp';
  static const String settings = '/settings';
  static const String subscriptionList = '/subscription-list';
  static const String notification = '/notification';
  static const String imageZoom = '/image-zoom';
  static const String connectMap = '/connect-map';
  static const String profile = '/profile';
  static const String turnByTurnNavigation = '/turn-by-turn-navigation';
  static const String unknown = '/unknown';

  static final List<GetPage<dynamic>> pages = [
    GetPage(name: splash, page: () => const SplashScreen()),
    GetPage(name: intro, page: () => const IntroScreen()),
    GetPage(name: login, page: () => const LoginScreen()),
    GetPage(name: signup, page: () => const SignupScreen()),
    GetPage(name: forgetPassword, page: () => const ForgetPasswordScreen()),
    GetPage(name: setNewPassword, page: () => const SetNewPasswordScreen()),
    GetPage(name: otp, page: () => const OTPScreen()),
    GetPage(name: homeNavigator, page: () => const HomeNavigatorScreen()),
    GetPage(name: settings, page: () => const SettingsScreen()),
    GetPage(name: subscriptionList, page: () => const SubscriptionListScreen()),
    GetPage(name: notification, page: () => const NotificationScreen()),
    GetPage(name: imageZoom, page: () => const ImageZoomScreen()),
    GetPage(name: connectMap, page: () => const ConnectMapScreen()),
    GetPage(name: profile, page: () => const ProfileScreen()),
    GetPage(
      name: turnByTurnNavigation,
      page: () => const TurnByTurnMapNavigationScreen(),
    ),
  ];
  static final GetPage<dynamic> unknownScreenRoute = GetPage(
    name: unknown,
    page: () => const UnknownScreen(),
  );
}
