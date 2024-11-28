import 'dart:ui';

import 'package:easybook/app/app_preferences.dart';
import 'package:easybook/app/di.dart';
import 'package:intl/intl.dart';

class IntlFormatter {
  static Locale get _local => instance<AppPreferences>().getLocale();
  static String timeFormat(DateTime date, {Locale? local}) {
    return DateFormat("h:mm a", (local ?? _local).toLanguageTag()).format(date);
  }

  static String dateFormat(DateTime date, {Locale? local}) {
    // YEAR_NUM_MONTH_WEEKDAY_DAY
    return DateFormat(DateFormat.YEAR_NUM_MONTH_WEEKDAY_DAY,
            (local ?? _local).toLanguageTag())
        .format(date);
  }

  static String dateTimeFormat(DateTime date, {Locale? local}) {
    return "${dateFormat(date, local: local)}, ${timeFormat(date, local: local)}";
  }

  static String periodFormat(DateTime date) {
    return DateFormat(DateFormat.ABBR_STANDALONE_MONTH, _local.toLanguageTag())
        .format(date);
  }
}
