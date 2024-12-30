import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../common/widgets/app_button.dart';
import '../../../common/widgets/items_selector_field.dart';
import '../../../common/widgets/shimmers.dart';
import '../../../resources/assets_manager.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/helpers.dart';
import '../../../resources/strings_manager.dart';
import '../../../resources/values_manager.dart';
import '../cubit/create_reservation_cubit.dart';
import '../cubit/create_reservation_states.dart';
import '../widgets/reservation_button.dart';
import '../../../common/widgets/app_calendar.dart';
import '../widgets/reservation_header.dart';
import '../widgets/reservation_image_picker.dart';

class ReservationDepositPage extends StatelessWidget {
  const ReservationDepositPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateReservationCubit, CreateReservationStates>(
        builder: (context, state) {
      final cubit = CreateReservationCubit.get(context);
      return Form(
        key: cubit.depositKey,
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
                  title: AppStrings.addDeposit.tr(),
                  subTitle: AppStrings.addDepositMsg.tr(),
                ),
                AppSize.s40.height,
                if (cubit.reservationObject.totalCost != 0 &&
                    (cubit.selectedRootosh.isEmpty &&
                        cubit.giftCoupon == null)) ...[
                  /* -------------------------------------------------------------------------- */
                  /*                               Payment Method                               */
                  /* -------------------------------------------------------------------------- */
                  ConditionalBuilder(
                    condition: cubit.loadingPaymentMethods,
                    builder: (context) => ShimmerHelpers.getFieldShimmer(),
                    fallback: (context) => ItemsFieldSelector<PaymentMethod>(
                      fieldLabel: AppStrings.paymentMethod.tr(),
                      values: cubit.paymentTypes,
                      validator: cubit.fieldsValidator,
                      showSelection: false,
                      singleSelection: true,
                      controller: TextEditingController(
                          text: AppConstants.isArabic
                              ? cubit.reservationObject.paymentMethod?.arName
                              : cubit.reservationObject.paymentMethod?.enName),
                      selected: cubit.reservationObject.paymentMethod == null
                          ? []
                          : [cubit.reservationObject.paymentMethod!],
                      textBuilder: (s) =>
                          AppConstants.isArabic ? s.arName : s.enName,
                      onSave: (result) => result.isEmpty
                          ? null
                          : cubit.selectPaymentMethod(result.first),
                    ),
                  ),
                  /* -------------------------------------------------------------------------- */
                  /*                               Deposit Amount                               */
                  /* -------------------------------------------------------------------------- */
                  TextFormField(
                    controller: cubit.depositController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    validator: cubit.depositValidator,
                    decoration: InputDecoration(
                      hintText: "0.0",
                      labelText: AppStrings.addDeposit.tr(),
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      suffix: Text(AppStrings.sar.tr()),
                    ),
                  ),
                  AppSize.s30.height,

                  /* -------------------------------------------------------------------------- */
                  /*                                Image Picker                                */
                  /* -------------------------------------------------------------------------- */
                  ReservationImagePicker(
                    selected: cubit.reservationObject.deposit,
                    onPick: cubit.onPickDeposit,
                  ),
                  AppSize.s40.height,
                ],

                /* -------------------------------------------------------------------------- */
                /*                                    Notes                                   */
                /* -------------------------------------------------------------------------- */
                TextFormField(
                  controller: cubit.reservationObject.notesController,
                  maxLines: 4,
                  // validator: cubit.fieldsValidator,
                  style: context.textTheme.titleMedium,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.all(AppPadding.p20),
                    hintText: AppStrings.notes.tr(),
                    filled: true,
                    fillColor: ColorManager.offWhite,
                    enabled: false,
                  ),
                ),
                AppSize.s30.height,
                /* -------------------------------------------------------------------------- */
                /*                                 Next Button                                */
                /* -------------------------------------------------------------------------- */
                ReservationButton(
                  text: AppStrings.next.tr(),
                  isFree: cubit.giftCoupon != null,
                  servicesCount: cubit.reservationObject.services.length,
                  totalCost: cubit.reservationObject.totalCost,
                  totalBeforeDiscount: cubit.totalBeforeDisount,
                  totalPeriod: cubit.reservationObject.totalDuration,
                  onPressed: (cubit.reservationObject.deposit == null &&
                          cubit.reservationObject.totalCost != 0 &&
                          cubit.selectedRootosh.isEmpty &&
                          cubit.giftCoupon == null)
                      ? null
                      : () {
                          cubit.createReservation(context);
                        },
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
