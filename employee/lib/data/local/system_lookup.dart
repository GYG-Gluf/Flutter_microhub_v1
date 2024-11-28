// To parse this JSON data, do
//
//     final systemLookUp = systemLookUpFromJson(jsonString);

import 'dart:convert';

import 'package:flutter/material.dart';

import '../../presentation/resources/language_manager.dart';



SystemLookUp systemLookUpFromJson(String str) =>
    SystemLookUp.fromJson(json.decode(str));

class SystemLookUp {
  final List<WeekDay> days;
  final List<AppLanguage> languages;

  List<TimeOfDay> get dayHours {
    List<TimeOfDay> hours = [];
    for (int i = 0; i < 24; i++) {
      hours.add(TimeOfDay(hour: i, minute: 0));
    }

    return hours;
  }

  SystemLookUp({
    required this.days,
    required this.languages,
  });

  factory SystemLookUp.fromJson(Map<String, dynamic> json) => SystemLookUp(
        days: List<WeekDay>.from(
            json["WeekDays"].map((x) => WeekDay.fromJson(x))),
        languages: List<AppLanguage>.from(
            json["Languages"].map((x) => AppLanguage.fromJson(x))),
      );
}

/* -------------------------------------------------------------------------- */
/*                                  Day Hour                                  */
/* -------------------------------------------------------------------------- */
class DayHour {
  final TimeOfDay hour;
  DayHour(this.hour);

  // 24-hour format
  late int startHour = hour.hour;
  late int endHour = startHour + 1;

  int get _startHour => (hour.hour < 12 ? hour.hour : hour.hour - 12);
  int get start => _startHour;
  int get end => start + 1;

  String get period => hour.period.name.toUpperCase(); // AM / PM
  String get toStr => "${hour.hour}:${hour.minute}";
  String get startStr => "$startHour:00";
  String get endStr => endHour == 24 ? "11:59:00" : "$endHour:00";
}

/* -------------------------------------------------------------------------- */
/*                                  Week Day                                  */
/* -------------------------------------------------------------------------- */
class WeekDay {
  int id;
  String arName;
  String enName;
  String enFullName;

  WeekDay({
    required this.id,
    required this.arName,
    required this.enName,
    required this.enFullName,
  });

  factory WeekDay.fromJson(Map<String, dynamic> json) => WeekDay(
        id: json["id"],
        arName: json["arDayName"],
        enName: json["enDayName"],
        enFullName: json["en_full_name"],
      );
}

/* -------------------------------------------------------------------------- */
/*                                App Language                                */
/* -------------------------------------------------------------------------- */
class AppLanguage {
  int id;
  String name;
  Locale local;

  AppLanguage({
    required this.id,
    required this.name,
    required this.local,
  });

  factory AppLanguage.fromJson(Map<String, dynamic> json) => AppLanguage(
        id: json["id"],
        name: json["name"],
        local: json["id"] == 1 ? ARABIC_LOCALE : ENGLISH_LOCALE,
      );
}
