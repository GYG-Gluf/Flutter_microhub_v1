import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:flutter/material.dart';

import '../presentation/resources/constants_manager.dart';
import '../presentation/resources/language_manager.dart';
import '../presentation/resources/strings_manager.dart';
import '../presentation/resources/values_manager.dart';
import 'constants.dart';

extension NonNullString on String? {
  String orEmpty() => this ?? Constants.empty;
  bool get isValidEmail => RegExp(
          r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
      .hasMatch(this ?? "");

  bool get isEnglish {
    RegExp regExp = RegExp(r'[a-z]');
    return regExp.hasMatch(orEmpty());
  }

  TextAlign get textAlign => isEnglish ? TextAlign.left : TextAlign.right;
}

extension NonNullInt on int? {
  int orZero() => this ?? Constants.zero;

  String get shiftedToTwoDigits {
    if (this == null) return "0";

    if (this! >= 0 && this! < 10) {
      return '0$this';
    } else {
      return this!.toString();
    }
  }
}

extension NumExtension on num {
  Widget get width => SizedBox(width: this as double);
  Widget get height => SizedBox(height: this as double);
}

extension TimeOfDayExtension on TimeOfDay {
  String get toStringPeriod => "$hour:$minute";
}

extension NonNullBool on bool? {
  bool orFalse() => this ?? false;
  bool orTrue() => this ?? true;
}

extension NonNullStringDateTime on String? {
  DateTime dateTimeValue() => orEmpty().isEmpty
      ? DateTime.now()
      : DateTime.tryParse(this!) ?? DateTime.now();
}

extension NonNullDouble on double? {
  double orZero() => this ?? Constants.zeroD;

  double fixed(int digits) {
    String tmp = this?.toStringAsFixed(digits) ?? "0.0";
    return double.parse(tmp);
  }

  bool hasFraction() =>
      (this ?? Constants.zeroD) - (this?.ceil() ?? Constants.zeroD) !=
      Constants.zeroD;
}

extension SizesHelper on BuildContext {
  Size get screen => MediaQuery.sizeOf(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ThemeData get theme => Theme.of(this);
  EdgeInsets get leadingPadding => EdgeInsets.only(
        right: AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
        left: !AppConstants.isArabic ? AppPadding.p15 : AppPadding.p0,
      );
}

extension DateTimeHelper on DateTime {
  int get localWeekDay => (weekday + 2) % 7 == 0 ? 7 : (weekday + 2) % 7;

  String get localFormat => IntlFormatter.dateFormat(this);
  String get localTimeFormat => IntlFormatter.timeFormat(this);
  String get localDateTimeFormat => IntlFormatter.dateTimeFormat(this);
  String get enDateTimeFormat =>
      IntlFormatter.dateTimeFormat(this, local: ENGLISH_LOCALE);
  // String getDiffString(DateTime date) {
  //   final diff = DateTime.now().difference(date);
  //   String result = '';
  //   /* ------------------------------- Is Comming ------------------------------- */
  //   if (diff.isNegative) {
  //     result =
  //         '${AppStrings.inPeriod.tr()} ${diff.inDays * -1 + 1} ${AppStrings.days.tr()}';
  //   } else if (diff.inDays == 0) {
  //     /* ------------------------------- Today ------------------------------- */
  //     result = AppStrings.today.tr();
  //   } else if (diff.inDays > 30) {
  //     /* ------------------------------- More Than Month ------------------------------- */
  //     result =~
  //         '${(diff.inDays / 30).ceil()} ${AppStrings.month.tr()} ${AppStrings.ago.tr()}';
  //   } else {
  //     /* ------------------------------- Less Than Month ------------------------------- */
  //     result = '${diff.inDays} ${AppStrings.days.tr()} ${AppStrings.ago.tr()}';
  //   }
  //   return result;
  // }

  String get remainingTime {
    Duration remainingTime = difference(DateTime.now());

    final days = remainingTime.inDays;
    final hours = remainingTime.inHours - (remainingTime.inDays * 24);
    return "$days ${AppStrings.days.tr()} - $hours ${AppStrings.hours.tr()}";
  }

  String toId() {
    var result = toString().replaceAll("-", Constants.empty);
    result = result.replaceAll(" ", Constants.empty);
    result = result.replaceAll(":", Constants.empty);
    result = result.replaceAll(".", Constants.empty);
    return result;
  }

  (DateTime, DateTime) get firstAndLastMonthDay {
    final DateTime firstDay = copyWith(day: 1, hour: 0, minute: 0);
    final DateTime lastDay = firstDay
        .copyWith(month: firstDay.month + 1, hour: 23, minute: 59)
        .subtract(const Duration(days: 1));
    return (firstDay, lastDay);
  }

  (DateTime, DateTime) get firstAndLastDayOfWeek {
    int diff = weekday - DateTime.saturday;
    if (diff < 0) {
      diff += 7;
    }
    final firstDay = subtract(Duration(days: diff)).copyWith(
      hour: 0,
      minute: 0,
      second: 0,
      millisecond: 0,
      microsecond: 0,
    );
    final lastDay = firstDay.add(const Duration(days: 6)).copyWith(
      hour: 23,
      minute: 59,
      second: 59,
      millisecond: 999,
      microsecond: 999,
    );
    return (firstDay, lastDay);
  }
}
