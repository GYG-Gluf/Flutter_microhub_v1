import 'dart:io';

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/assets_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ionicons/ionicons.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../common/widgets/app_button.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/helpers.dart';
import '../../../resources/strings_manager.dart';
import '../../../resources/values_manager.dart';
import '../cubit/create_reservation_cubit.dart';
import '../cubit/create_reservation_states.dart';
import '../widgets/reservation_button.dart';
import '../../../common/widgets/app_calendar.dart';
import '../widgets/reservation_header.dart';
import '../widgets/time_slots_builder.dart';

class ReservationCaledarPage extends StatelessWidget {
  const ReservationCaledarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateReservationCubit, CreateReservationStates>(
        builder: (context, state) {
      final cubit = CreateReservationCubit.get(context);
      return Form(
        canPop: false,
        onPopInvoked: (_) => cubit.goPrevius(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppPadding.p20,
            vertical: AppPadding.p40,
          ),
          child: ConstrainedBox(
            constraints:
                const BoxConstraints(maxWidth: AppConstants.maxScreenWidth),
            child: Column(
              children: [
                /* -------------------------------------------------------------------------- */
                /*                               Header Builder                               */
                /* -------------------------------------------------------------------------- */
                ReservationHeader(
                  onBack: cubit.goPrevius,
                  title: AppStrings.selectDateTime.tr(),
                  subTitle: AppStrings.selectDateTimeMsg.tr(),
                ),
                AppSize.s30.height,
                /* -------------------------------------------------------------------------- */
                /*                               Suggested Time                               */
                /* -------------------------------------------------------------------------- */

                ConditionalBuilder(
                  condition: cubit.loadingNearestSlot,
                  builder: (context) => ShimmerHelpers.getFieldShimmer(),
                  fallback: (context) => cubit.suggestedTimeSlot == null
                      ? const SizedBox()
                      : _SuggestedSlotBuilder(
                          slot: cubit.suggestedTimeSlot!,
                          onSelect: cubit.selectNearestSlot,
                        ),
                ),
                AppSize.s30.height,
                /* -------------------------------------------------------------------------- */
                /*                               Caledar Builder                              */
                /* -------------------------------------------------------------------------- */
                AppCalenderPicker(
                  selectedDay: cubit.reservationObject.date,
                  checkSlotDayAvailable: cubit.checkDateAvailable,
                  onDaySelection: cubit.selectDate,
                ),
                /* -------------------------------------------------------------------------- */
                /*                             Time Slot Selector                             */
                /* -------------------------------------------------------------------------- */
                ConditionalBuilder(
                  condition: cubit.loadingAvaiableSlots,
                  builder: (context) => ShimmerHelpers.getFieldShimmer(),
                  fallback: (context) => Row(
                    children: [
                      Expanded(
                        child: TimeSlotWrapper(
                          selectedPeriod: cubit.selectedSlot,
                          periods: cubit.selectedDateTimeSlots,
                          onSelection: (slot) => cubit.selecTime(slot.from),
                        ),
                      ),
                    ],
                  ),
                ),

                AppSize.s30.height,
                // /* -------------------------------------------------------------------------- */
                // /*                                Time Selector                               */
                // /* -------------------------------------------------------------------------- */
                // GestureDetector(
                //   onTap: () => DialogsHelper.showTimePicker(
                //     context,
                //     initialValue: cubit.reservationObject.time,
                //     onConfirm: cubit.selecTime,
                //   ),
                //   child: TextFormField(
                //     enabled: false,
                //     controller:
                //         TextEditingController(text: cubit.regesterationTime),
                //     decoration: InputDecoration(
                //       suffixIcon: const Icon(Icons.arrow_drop_down_outlined),
                //       floatingLabelBehavior: FloatingLabelBehavior.always,
                //       labelText: AppStrings.selectReservationTime.tr(),
                //       hintText: "-- : --",
                //     ),
                //   ),
                // ),
                // AppSize.s30.height,
                /* -------------------------------------------------------------------------- */
                /*                                 Next Button                                */
                /* -------------------------------------------------------------------------- */
                ReservationButton(
                  text: AppStrings.next.tr(),
                  isFree: cubit.giftCoupon != null,
                  servicesCount: cubit.reservationObject.services.length,
                  totalBeforeDiscount: cubit.totalBeforeDisount,
                  totalCost: cubit.reservationObject.totalCost,
                  totalPeriod: cubit.reservationObject.totalDuration,
                  onPressed: cubit.reservationObject.date == null ||
                          cubit.reservationObject.time == null
                      ? null
                      : (cubit.selectedRootosh.isNotEmpty
                           ||
                          cubit.giftCoupon != null
                          ? () => cubit.createReservation(context)
                          : cubit.goNext),
                ),
                /* -------------------------------------------------------------------------- */
                /*                                  Safe Area                                 */
                /* -------------------------------------------------------------------------- */
                const SafeArea(
                  top: false,
                  child: SizedBox(),
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}

class _SuggestedSlotBuilder extends StatelessWidget {
  const _SuggestedSlotBuilder(
      {super.key, required this.slot, required this.onSelect});
  final TimeSlot slot;
  final VoidCallback onSelect;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p15,
        vertical: AppPadding.p20,
      ),
      decoration: BoxDecoration(
        color: ColorManager.lightPrimary,
        borderRadius: BorderRadius.circular(AppSize.s20),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppPadding.p7,
              vertical: AppPadding.p7,
            ),
            decoration: BoxDecoration(
              color: ColorManager.primary,
              borderRadius: BorderRadius.circular(AppSize.s15),
            ),
            child: SvgPicture.asset(
              SvgAssets.clock,
              height: AppSize.s30,
              width: AppSize.s30,
            ),
          ),
          AppSize.s10.width,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /* ---------------------------------- Date ---------------------------------- */
                FittedBox(
                  child: Text(
                    "${AppStrings.next.tr()} ${slot.duration} ${AppStrings.minute.tr()} ${AppStrings.availableAt.tr()}",
                    style: context.textTheme.titleLarge,
                  ),
                ),
                AppSize.s6.height,
                /* ---------------------------------- Date ---------------------------------- */
                Text.rich(
                  style: context.textTheme.bodySmall,
                  /* ------------------------------ Date Builder ------------------------------ */
                  TextSpan(
                    text: "${IntlFormatter.dateFormat(slot.from.toLocal())} ",
                    style: context.textTheme.bodySmall
                        ?.copyWith(color: ColorManager.primary),
                    children: [
                      /* -------------------------------- From Hour ------------------------------- */
                      TextSpan(
                        text: "${AppStrings.from.tr()} ",
                        style: context.textTheme.bodySmall,
                      ),
                      TextSpan(
                          text: IntlFormatter.timeFormat(slot.from.toLocal())),
                      /* --------------------------------- To Hour -------------------------------- */
                      TextSpan(
                        text: " ${AppStrings.to.tr()} ",
                        style: context.textTheme.bodySmall,
                      ),
                      TextSpan(
                          text: IntlFormatter.timeFormat(slot.to.toLocal())),
                    ],
                  ),
                ),
              ],
            ),
          ),
          /* --------------------------------- Button --------------------------------- */
          TextButton(
            onPressed: onSelect,
            child: Text(
              AppStrings.select.tr(),
            ),
          ),

          // IconButton.outlined(
          //   color: ColorManager.white,

          //   onPressed: () {},
          //   icon: const Icon(
          //     CupertinoIcons.checkmark_alt,
          //     color: ColorManager.primary,
          //   ),
          // ),
        ],
      ),
    );
  }
}
