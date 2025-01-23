import 'app_enums.dart';

class Constants {
  static const String baseUrl =
      "https://easy-book-backend-ahmeds-projects-c0b330d5.vercel.app/";
  // /https://easy-book-backend-ahmeds-projects-c0b330d5.vercel.app/
  // https://easy-book-backend-two.vercel.app/
  // https://easy-book-backend-seven.vercel.app/
  // static const String testingBaseUrl = "https://easy-book-backend-two.vercel.app/";
  static const String testingBaseUrl = baseUrl;

  static const String notificationsUrl = "https://fcm.googleapis.com/fcm/send";

  static String token = empty;

  static const String empty = "";
  static const int zero = 0;
  static const double zeroD = 0.0;
  static const int apiTimeOut = 90;
  static const int maxInteger = 2147483647;
  static UserRole? role;
}
