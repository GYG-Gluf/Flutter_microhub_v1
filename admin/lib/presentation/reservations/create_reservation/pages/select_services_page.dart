import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/common/widgets/items_selector_field.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../resources/color_manager.dart';
import '../../../resources/routes_manager.dart';
import '../../../resources/strings_manager.dart';
import '../../../resources/values_manager.dart';
import '../cubit/create_reservation_cubit.dart';
import '../cubit/create_reservation_states.dart';
import '../widgets/reservation_button.dart';
import '../widgets/reservation_header.dart';
import '../widgets/selected_service_builder.dart';

Color _colorFromHex(String hex) {
  final h = hex.replaceAll('#', '');
  return Color(int.parse('FF$h', radix: 16));
}

class SelectServicesPage extends StatelessWidget {
  const SelectServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateReservationCubit, CreateReservationStates>(
        builder: (context, state) {
      final cubit = CreateReservationCubit.get(context);

      // السطر ده هو السر: بيأمر السيستم يحمل الفروع لو كانت لسه فاضية
      if (cubit.availableBranches.isEmpty && !cubit.loadingBranches) {
        Future.microtask(() => cubit.getBranches());
      }

      return Form(
        canPop: false,
        onPopInvokedWithResult: (_, __) => cubit.goPrevius(),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppPadding.p20,
            vertical: AppPadding.p40,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /* -------------------------------------------------------------------------- */
              /* Header Builder                               */
              /* -------------------------------------------------------------------------- */
              ReservationHeader(
                onBack: cubit.goPrevius,
                title: AppStrings.selectServices.tr(),
                subTitle: AppStrings.selectServiceMsg.tr(),
              ),
              AppSize.s40.height,

              /* -------------------------------------------------------------------------- */
              /* Branch Selector (Modern Buttons)                              */
              /* -------------------------------------------------------------------------- */
              if (cubit.loadingBranches)
                ShimmerHelpers.getFieldShimmer(),
              
              if (!cubit.loadingBranches && cubit.availableBranches.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "اختر الفرع",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    AppSize.s10.height,
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: cubit.availableBranches.map((branch) {
                        bool isSelected = cubit.reservationObject.branch?.id == branch.id;
                        return InkWell(
                          onTap: () {
                            cubit.selectBranch(branch);
                          },
                          borderRadius: BorderRadius.circular(AppSize.s8),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: AppPadding.p20,
                                vertical: AppPadding.p12),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? ColorManager.primary
                                  : Colors.transparent,
                              border: Border.all(color: ColorManager.primary),
                              borderRadius: BorderRadius.circular(AppSize.s8),
                            ),
                            child: Text(
                              branch.name,
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : ColorManager.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              AppSize.s20.height,

              /* -------------------------------------------------------------------------- */
              /* Color Code Picker                              */
              /* -------------------------------------------------------------------------- */
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "كود اللون",
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  AppSize.s10.height,
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: CreateReservationCubit.bookingColors.map((hex) {
                      final color = _colorFromHex(hex);
                      final isSelected = cubit.selectedColorCode == hex;
                      return GestureDetector(
                        onTap: () => cubit.selectColor(
                            cubit.selectedColorCode == hex ? null : hex),
                        child: Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? Colors.white
                                  : Colors.transparent,
                              width: 3,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: isSelected
                                    ? color.withOpacity(0.6)
                                    : Colors.black12,
                                blurRadius: isSelected ? 6 : 2,
                                spreadRadius: isSelected ? 2 : 0,
                              ),
                            ],
                          ),
                          child: isSelected
                              ? const Icon(Icons.check,
                                  color: Colors.white, size: 18)
                              : null,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
              AppSize.s20.height,

              /* -------------------------------------------------------------------------- */
              /* Coupon                                   */
              /* -------------------------------------------------------------------------- */
              Center(
                child: TextFormField(
                  controller: cubit.couponCodeController,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: AppStrings.coupon.tr(),
                    hintText: AppStrings.coupon.tr(),
                    suffixIcon: IconButton(
                      onPressed: () => cubit.getGiftCoupon(),
                      icon: const Icon(
                        Icons.search,
                        color: ColorManager.primary,
                      ),
                    ),
                  ),
                ),
              ),
              AppSize.s10.height,

              /* -------------------------------------------------------------------------- */
              /* Services Selector                             */
              /* -------------------------------------------------------------------------- */
              ConditionalBuilder(
                condition: cubit.loadingServices,
                builder: (context) => ShimmerHelpers.getFieldShimmer(),
                fallback: (context) => Center(
                  child: ItemsFieldSelector<SystemService>(
                      alignment: CrossAxisAlignment.center,
                      fieldLabel: AppStrings.selectServices.tr(),
                      values: cubit.availableServices,
                      validator: cubit.fieldsValidator,
                      selected: cubit.reservationObject.services,
                      textBuilder: (s) =>
                          "${AppConstants.isArabic ? s.arName : s.enName} - ${s.price} ${AppStrings.sar.tr()}\n${s.duration.inMinutes} ${AppStrings.minute.tr()}",
                      onSave: (result) {
                        cubit.selectServices(result);
                        cubit.removeSelectedOffer();
                        cubit.removeSelectedGiftCoupon();
                      },
                      selectedBuilder: (context, items) => Column(
                            children: items
                                .map(
                                  (service) => ReservationSelectedService(
                                    service: service,
                                    showPrice: cubit.giftCoupon == null,
                                    leading: cubit.isSharableOffer ||
                                            cubit.giftCoupon != null
                                        ? Checkbox(
                                            value: cubit.giftCoupon != null
                                                ? cubit.isCouponServiceSelected(
                                                    service)
                                                : cubit
                                                    .isSharableOfferServiceSelected(
                                                        service),
                                            onChanged: (_) => cubit
                                                        .giftCoupon !=
                                                    null
                                                ? cubit.switchCouponService(
                                                    service)
                                                : cubit
                                                    .switchSharableOfferService(
                                                        service),
                                          )
                                        : null,
                                    onRemove: () =>
                                        cubit.removeService(service),
                                  ),
                                )
                                .toList(),
                          )),
                ),
              ),

              /* -------------------------------------------------------------------------- */
              /* See Available Offers                            */
              /* -------------------------------------------------------------------------- */
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  onPressed: () => context.push(
                    Routes.selectOffer,
                    extra: [
                      cubit.reservationObject.branch!,
                      (offer) => cubit.selectOffer(offer, false),
                    ],
                  ),
                  child:
                      Text("${AppStrings.seeAvailableOffers.tr()}${"?".tr()}"),
                ),
              ),

              /* -------------------------------------------------------------------------- */
              /* See Sharable Offers                             */
              /* -------------------------------------------------------------------------- */
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(
                  onPressed: () => context.push(
                    Routes.selectSharableOffer,
                    extra: [
                      cubit.reservationObject.branch!,
                      (offer) => cubit.selectOffer(offer, true),
                    ],
                  ),
                  child: Text("${AppStrings.sharableOffers.tr()}${"?".tr()}"),
                ),
              ),
              AppSize.s20.height,

              /* -------------------------------------------------------------------------- */
              /* Next Button                                */
              /* -------------------------------------------------------------------------- */
              ReservationButton(
                text: AppStrings.next.tr(),
                isFree: cubit.giftCoupon != null,
                servicesCount: cubit.reservationObject.services.length,
                totalBeforeDiscount: cubit.totalBeforeDisount,
                totalCost: double.parse(
                    cubit.reservationObject.totalCost.toStringAsFixed(2)),
                totalPeriod: cubit.reservationObject.totalDuration,
                onPressed: cubit.reservationObject.services.isEmpty &&
                            cubit.selectedRootosh.isEmpty ||
                        (cubit.isSharableOffer &&
                            cubit.sharableOfferServices.isEmpty) ||
                        (cubit.giftCoupon != null &&
                            cubit.couponServices.isEmpty)
                    ? null
                    : cubit.goToCalendar,
              ),
              AppSize.s20.width,
              /* -------------------------------------------------------------------------- */
              /* Safe Area                                 */
              /* -------------------------------------------------------------------------- */
              const SafeArea(
                top: false,
                child: SizedBox(),
              )
            ],
          ),
        ),
      );
    });
  }
}