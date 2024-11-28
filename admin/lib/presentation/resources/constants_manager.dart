import 'values_manager.dart';

class AppConstants {
  static const int splashDelay = 2;
  static const int sliderAnimationTime = 400;
  static const double maxScreenWidth = AppSize.s550;
  static bool isArabic = false;
  static bool isDarkTheme = false;
  static const String urlRegx =
      r'https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)';

  static final RegExp emojiRegx = RegExp(
      r'(\u00a9|\u00ae|[\u2000-\u3300]|\ud83c[\ud000-\udfff]|\ud83d[\ud000-\udfff]|\ud83e[\ud000-\udfff])');
}
