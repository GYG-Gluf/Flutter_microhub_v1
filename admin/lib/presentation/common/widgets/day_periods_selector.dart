import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/horizontal_seperator.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../app/di.dart';
import '../../../data/local/system_lookup.dart';
import '../../../domain/models/backend_models.dart';
import '../../resources/color_manager.dart';
import '../../resources/values_manager.dart';
import 'week_days_selector.dart';

class AppPeriodsBuilder extends StatelessWidget {
  const AppPeriodsBuilder({
    super.key,
    required this.selectedDay,
    required this.selectedPeriods,
    this.onSelectDay,
    this.onSelectPeriod,
  });

  final WeekDay? selectedDay;
  final List<TimeSlot>? selectedPeriods;
  final void Function(WeekDay)? onSelectDay;
  final void Function(TimeSlot)? onSelectPeriod;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppDaysSelector(
            selectedDay: selectedDay,
            onSelection: onSelectDay,
          ),

          const SizedBox(height: AppSize.s30),

          // time period selector
          SafeArea(
            child: TimeSlotsSelector(
              onSelection: onSelectPeriod,
              selectedPeriods: selectedPeriods,
            ),
          ),
        ],
      ),
    );
  }
}

class DayPeriodWidget extends StatelessWidget {
  const DayPeriodWidget(
      {super.key,
      required this.hour,
      required this.isSelected,
      required this.onSelection});
  final TimeSlot hour;
  final bool isSelected;
  final void Function(TimeSlot)? onSelection;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onSelection?.call(hour),
      child: Container(
        // height: AppSize.s35.h,
        padding: _padding,
        constraints: getConstrains(context),
        decoration: _kDecoration,
        child: Center(
          child: Text(
            "${hour.from.localTimeFormat.replaceFirst(":00", "")}-${hour.to.localTimeFormat.replaceFirst(":00", "")}",
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isSelected ? ColorManager.white : ColorManager.grey,
                ),
          ),
        ),
      ),
    );
  }

  BoxConstraints getConstrains(context) => BoxConstraints.tightForFinite(
        width: MediaQuery.of(context).size.width / 4.4,
      );

  BoxDecoration get _kDecoration => BoxDecoration(
        borderRadius: BorderRadius.circular(AppSize.s20),
        color: !isSelected ? ColorManager.grey1 : ColorManager.primary,
      );

  EdgeInsets get _padding => const EdgeInsets.symmetric(
        vertical: AppPadding.p12,
        horizontal: AppPadding.p2,
      );
  BoxConstraints getConstranins(context) => BoxConstraints.tightForFinite(
        width: MediaQuery.of(context).size.width / 4.4,
      );
}

class TimeSlotsSelector extends StatelessWidget {
  const TimeSlotsSelector(
      {super.key, required this.selectedPeriods, required this.onSelection});

  final List<TimeSlot>? selectedPeriods;
  final void Function(TimeSlot)? onSelection;

  int getStart(hour) => hour.start == 0 ? 12 : hour.start;

  List<TimeSlot> get _dayPeriods => instance<SystemLookUp>()
      .dayHours
      .map(
        (item) {
      DateTime nowUtc = DateTime.now().toUtc();
      return TimeSlot(
        DateTime.utc(nowUtc.year, nowUtc.month, nowUtc.day, item.hour),
        DateTime.utc(nowUtc.year, nowUtc.month, nowUtc.day, item.hour + 1),
        60,
      );
    },
  )
      .toList();


  bool _isSelected(TimeSlot d) {
    for (TimeSlot day in selectedPeriods ?? []) {
      if (day.from.hour == d.from.hour) return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Wrap(
          spacing: 5,
          runSpacing: 10,
          children: _dayPeriods
              .sublist(0, 12)
              .map(
                (e) => DayPeriodWidget(
                  hour: e,
                  isSelected: _isSelected(e),
                  onSelection: onSelection,
                ),
              )
              .toList(),
        ),
        const HorizontalSeperator(margin: AppPadding.p20),
        Wrap(
          spacing: 5,
          runSpacing: 10,
          children: _dayPeriods
              .sublist(12)
              .map(
                (e) => DayPeriodWidget(
                  hour: e,
                  isSelected: _isSelected(e),
                  onSelection: onSelection,
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
