import 'package:easybook/app/app_preferences.dart';
import 'package:easybook/app/di.dart';

class NumbersLocalization {
  static final List<String> _numbers = [
    "٠",
    "١",
    "٢",
    "٣",
    "٤",
    "٥",
    "٦",
    "٧",
    "٨",
    "٩",
    "0",
    "1",
    "2",
    "3",
    "4",
    "5",
    "6",
    "7",
    "8",
    "9",
  ];

  static bool isNumber(String char) {
    // works on 1 char
    return _numbers.contains(char);
  }

  static convertToEn(String num) {
    num = num.replaceAll("٠", "0");
    num = num.replaceAll("١", "1");
    num = num.replaceAll("٢", "2");
    num = num.replaceAll("٣", "3");
    num = num.replaceAll("٤", "4");
    num = num.replaceAll("٥", "5");
    num = num.replaceAll("٦", "6");
    num = num.replaceAll("٧", "7");
    num = num.replaceAll("٨", "8");
    num = num.replaceAll("٩", "9");
    return num;
  }

  static convertToAr(String num) {
    num = num.replaceAll("0", "٠");
    num = num.replaceAll("1", "١");
    num = num.replaceAll("2", "٢");
    num = num.replaceAll("3", "٣");
    num = num.replaceAll("4", "٤");
    num = num.replaceAll("5", "٥");
    num = num.replaceAll("6", "٦");
    num = num.replaceAll("7", "٧");
    num = num.replaceAll("8", "٨");
    num = num.replaceAll("9", "٩");
    return num;
  }

  static convertToCurrentLocal(String num) {
    if (instance<AppPreferences>().isArabic) return convertToAr(num);
    return convertToEn(num);
  }
}
