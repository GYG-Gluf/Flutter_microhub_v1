import 'dart:io';
import 'dart:ui';
import 'package:flutter/foundation.dart'; // تم إضافة هذا السطر للتعرف على بيئة الويب

import 'package:easybook/app/extensions.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../presentation/resources/language_manager.dart';
import 'constants.dart';

class AppPreferences {
  final SharedPreferences _preferences;

  AppPreferences(this._preferences);

  init() {
    Constants.token = token;
  }

  Future destroy() async {
    String language = getLanguage();
    await _preferences.clear();
    setLanguage(language == "ar" ? LanguageType.ARABIC : LanguageType.ENGLISH);
    init();
    setFirstOpen();
  }

  /* -------------------------------------------------------------------------- */
  /* Token                                   */
  /* -------------------------------------------------------------------------- */
  setToken(String token) => _preferences.setString(
        PreferencesKeys.tokenKey,
        token,
      );

  String get token =>
      _preferences.getString(PreferencesKeys.tokenKey) ?? Constants.empty;
  /* -------------------------------------------------------------------------- */
  /* Refresh Token                               */
  /* -------------------------------------------------------------------------- */
  setRefreshToken(String token) => _preferences.setString(
        PreferencesKeys.refreshTokenKey,
        token,
      );

  String get refreshToken =>
      _preferences.getString(PreferencesKeys.refreshTokenKey) ??
      Constants.empty;

  setRefreshTokenExpire(DateTime date) => _preferences.setString(
        PreferencesKeys.refreshTokenExpireKey,
        date.toString(),
      );
  DateTime? get refreshTokenExpire {
    final cachedValue =
        _preferences.getString(PreferencesKeys.refreshTokenExpireKey);
    if (cachedValue == null) return null;

    return cachedValue.dateTimeValue();
  }

  /* -------------------------------------------------------------------------- */
  /* Language                                  */
  /* -------------------------------------------------------------------------- */
  String getLanguage() {
    String? lang = _preferences.getString(PreferencesKeys.languageKey);
    if (lang != null && lang.isNotEmpty) {
      return lang;
    } else {
      // التعديل تم هنا لحل مشكلة الويب
      String currentLocaleName;
      if (kIsWeb) {
        currentLocaleName = PlatformDispatcher.instance.locale.languageCode;
      } else {
        currentLocaleName = Platform.localeName;
      }

      bool isAr = currentLocaleName.contains("ar");
      return isAr
          ? LanguageType.ARABIC.getValue()
          : LanguageType.ENGLISH.getValue();
    }
  }

  setLanguage(LanguageType lang) async => _preferences.setString(
        PreferencesKeys.languageKey,
        lang.getValue(),
      );

  Locale getLocale() {
    String lang = getLanguage();
    if (lang == LanguageType.ARABIC.getValue()) {
      return ARABIC_LOCALE;
    } else {
      return ENGLISH_LOCALE;
    }
  }

  bool get isArabic => getLocale().languageCode == 'ar';

  /* -------------------------------------------------------------------------- */
  /* Email                                   */
  /* -------------------------------------------------------------------------- */
  setEmail(String value) => _preferences.setString(
        PreferencesKeys.emailKey,
        value,
      );

  String get email =>
      _preferences.getString(PreferencesKeys.emailKey) ?? Constants.empty;
  /* -------------------------------------------------------------------------- */
  /* Name                                    */
  /* -------------------------------------------------------------------------- */
  setName(String value) => _preferences.setString(
        PreferencesKeys.nameKey,
        value,
      );

  String get name =>
      _preferences.getString(PreferencesKeys.nameKey) ?? Constants.empty;

  /* -------------------------------------------------------------------------- */
  /* First Open                                 */
  /* -------------------------------------------------------------------------- */
  setFirstOpen() async => _preferences.setBool(
        PreferencesKeys.firstOpen,
        false,
      );
  bool get firstOpen => _preferences.getBool(PreferencesKeys.firstOpen) ?? true;
}

/* -------------------------------------------------------------------------- */
/* Preferences Keys                              */
/* -------------------------------------------------------------------------- */
class PreferencesKeys {
  static const String firstOpen = "First Open Key";
  static const String languageKey = "Language Key";
  static const String tokenKey = "Token Key";
  static const String refreshTokenKey = "Refresh Token Key";
  static const String refreshTokenExpireKey = "Refresh Token Expire Key";
  static const String emailKey = "Email Key";
  static const String nameKey = "Name Key";
}