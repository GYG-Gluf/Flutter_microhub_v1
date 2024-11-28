import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../app/di.dart';
import '../../../data/local/system_lookup.dart';
import '../../resources/color_manager.dart';
import '../../resources/constants_manager.dart';
import '../../resources/font_manager.dart';
import '../../resources/values_manager.dart';

class AppDaysSelector extends StatelessWidget {
  const AppDaysSelector({
    super.key,
    required this.selectedDay,
    required this.onSelection,
  });
  final WeekDay? selectedDay;
  final Function(WeekDay)? onSelection;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSize.s65,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: AppPadding.p10),
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          WeekDay day = instance<SystemLookUp>().days[index];
          return GestureDetector(
            onTap: () => onSelection?.call(day),
            child: Stack(
              alignment: Alignment.bottomCenter,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: AppPadding.p8),
                  child: _DayBuilder(
                    day: day,
                    selected: selectedDay?.id == day.id,
                  ),
                ),
                if (selectedDay == day)
                  const CircleAvatar(
                    backgroundColor: ColorManager.white,
                    radius: AppSize.s7,
                    child: CircleAvatar(
                      backgroundColor: ColorManager.primary,
                      radius: AppSize.s3,
                    ),
                  )
              ],
            ),
          );
        },
        separatorBuilder: (context, index) => const SizedBox(
          width: AppSize.s7,
        ),
        itemCount: 7,
      ),
    );
  }
}

class _DayBuilder extends StatelessWidget {
  const _DayBuilder({required this.day, required this.selected});
  final WeekDay day;
  final bool selected;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSize.s150,
      width: MediaQuery.of(context).size.width / 7 - 9,
      decoration: BoxDecoration(
        color: selected ? ColorManager.primary : ColorManager.offWhite,
        borderRadius: BorderRadius.circular(AppSize.s7),
        shape: BoxShape.rectangle,
        border: Border.all(
          color: ColorManager.grey1,
        ),
      ),
      child: Center(
        child: _DayTextBuilder(
          day,
          color: selected ? ColorManager.white : ColorManager.black,
        ),
      ),
    );
  }
}

class _DayTextBuilder extends StatelessWidget {
  const _DayTextBuilder(this.day, {required this.color});
  final WeekDay day;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Text(
      AppConstants.isArabic ? day.arName : day.enName,
      style: Theme.of(context)
          .textTheme
          .bodySmall
          ?.copyWith(color: color, fontSize: FontSize.s11.sp),
    );
  }
}
