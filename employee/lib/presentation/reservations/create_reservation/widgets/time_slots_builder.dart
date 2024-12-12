import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/constants_manager.dart';
import '../../../resources/font_manager.dart';
import '../../../resources/local_numbers_converter.dart';
import '../../../resources/strings_manager.dart';
import '../../../resources/values_manager.dart';

/* -------------------------------------------------------------------------- */
/*                               Periods Wrapper                              */
/* -------------------------------------------------------------------------- */
class TimeSlotWrapper extends StatelessWidget {
  const TimeSlotWrapper({
    super.key,
    required this.periods,
    required this.selectedPeriod,
    required this.onSelection,
  });
  final List<TimeSlot> periods;
  final TimeSlot? selectedPeriod;
  final void Function(TimeSlot) onSelection;

  bool _isSelected(TimeSlot period) => selectedPeriod == period;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (periods.isNotEmpty)
          Text(
            AppStrings.availableTime.tr(),
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeightManager.semiBold,
                ),
          ),
        // if (periods.isEmpty) const _EmptyAvailablePeriods(),
        if (periods.isNotEmpty)
          SizedBox(
            height: AppSize.s10.h,
          ),

              if (periods.isEmpty)
          Center(
            child: Text(
              AppStrings.noAvailableSlots.tr(),
              style: context.textTheme.titleMedium,
            ),
          ),


        /* -------------------------------------------------------------------------- */
        /*                                 AM Periods                                 */
        /* -------------------------------------------------------------------------- */
        if (amPeriods.isNotEmpty) ...[
          Text(
            am,
            style: Theme.of(context).textTheme.labelMedium,
          ),
          AppSize.s10.height,
          Center(
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              runAlignment: WrapAlignment.center,
              alignment: WrapAlignment.center,
              runSpacing: AppSize.s10,
              spacing: AppSize.s10,
              children: amPeriods
                  .map((period) => _DayPeriodWidget(
                        onSelection: onSelection,
                        isSelected: _isSelected(period),
                        hour: period,
                      ))
                  .toList(),
            ),
          ),
          AppSize.s10.height,
        ],
        /* -------------------------------------------------------------------------- */
        /*                                 PM Periods                                 */
        /* -------------------------------------------------------------------------- */
        if (pmPeriods.isNotEmpty) ...[
          Text(
            pm,
            style: Theme.of(context).textTheme.labelMedium,
          ),
          AppSize.s10.height,
          Center(
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              runAlignment: WrapAlignment.center,
              alignment: WrapAlignment.center,
              runSpacing: AppSize.s10,
              spacing: AppSize.s10,
              children: pmPeriods
                  .map((period) => _DayPeriodWidget(
                        onSelection: onSelection,
                        isSelected: _isSelected(period),
                        hour: period,
                      ))
                  .toList(),
            ),
          ),
        ],
      ],
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Getters                                  */
  /* -------------------------------------------------------------------------- */
  Iterable<TimeSlot> get amPeriods =>
      periods.where((element) => _isAmPeriod(element));
  Iterable<TimeSlot> get pmPeriods =>
      periods.where((element) => !_isAmPeriod(element));

  String get am => AppConstants.isArabic ? 'ص' : "AM";
  String get pm => AppConstants.isArabic ? 'م' : "PM";

  /* -------------------------------------------------------------------------- */
  /*                                   Helpers                                  */
  /* -------------------------------------------------------------------------- */
  _isAmPeriod(TimeSlot hour) => hour.from.toLocal().hour < 12;
}

/* -------------------------------------------------------------------------- */
/*                             Period Item Builder                            */
/* -------------------------------------------------------------------------- */
class _DayPeriodWidget extends StatelessWidget {
  const _DayPeriodWidget({
    required this.hour,
    required this.isSelected,
    required this.onSelection,
  });
  final TimeSlot hour;
  final bool isSelected;
  final void Function(TimeSlot) onSelection;

  String get startH => IntlFormatter.timeFormat(hour.from.toLocal());
  String get endH => IntlFormatter.timeFormat(hour.to.toLocal());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onSelection.call(hour);
      },
      child: Container(
        height: AppSize.s35.h,
        padding: _padding,
        constraints: getConstrains(context),
        decoration: _kDecoration,
        child: Center(
          child: FittedBox(
            child: Text(
              "$startH - $endH",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isSelected ? ColorManager.white : ColorManager.grey3,
                  ),
            ),
          ),
        ),
      ),
    );
  }

  BoxConstraints getConstrains(context) =>
      BoxConstraints.tightForFinite(width: AppSize.s180.w);

  BoxDecoration get _kDecoration => BoxDecoration(
        borderRadius: BorderRadius.circular(AppSize.s15),
        color: !isSelected ? ColorManager.grey1 : ColorManager.primary,
      );

  EdgeInsets get _padding => const EdgeInsets.symmetric(
        vertical: AppPadding.p4,
        horizontal: AppPadding.p7,
      );
  BoxConstraints getConstranins(context) => BoxConstraints.tightForFinite(
        width: MediaQuery.of(context).size.width / 4.4,
      );
}
