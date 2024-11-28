import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:flutter/material.dart';

import '../../resources/color_manager.dart';

class AppCalenderPicker extends StatelessWidget {
  const AppCalenderPicker({
    super.key,
    required this.selectedDay,
    required this.onDaySelection,
    this.checkSlotDayAvailable,
  });

  final DateTime? selectedDay;
  final void Function(DateTime) onDaySelection;
  final bool Function(DateTime date)? checkSlotDayAvailable;

  @override
  Widget build(BuildContext context) {
    return CalendarDatePicker2(
      config: CalendarDatePicker2Config(
        firstDate: DateTime.now(),
        selectableDayPredicate: checkSlotDayAvailable,
        selectedDayHighlightColor: ColorManager.primary,
        selectedDayTextStyle: context.textTheme.titleLarge?.copyWith(
          color: ColorManager.white,
        ),
        dayTextStyle: context.textTheme.titleMedium?.copyWith(
            // color: ColorManager.primary,
            ),
      ),

      /* ---------------------------- Selected Value ---------------------------- */
      value: [selectedDay],

      /* ---------------------------- On Value Changed ---------------------------- */
      onValueChanged: (dates) {
        if (dates.isNotEmpty) {
          onDaySelection.call(dates.first);
        }
      },
    );
  }
}
