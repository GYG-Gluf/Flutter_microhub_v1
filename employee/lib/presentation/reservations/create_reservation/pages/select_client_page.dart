import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/orders/order_action_history/view/order_action_history_view.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ionicons/ionicons.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../common/widgets/country_picker.dart';
import '../../../common/widgets/items_selector_field.dart';
import '../../../common/widgets/shimmers.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/helpers.dart';
import '../../../resources/routes_manager.dart';
import '../../../resources/strings_manager.dart';
import '../../../resources/values_manager.dart';
import '../../reservation_details/widgets/reservation_service_builder.dart';
import '../cubit/create_reservation_cubit.dart';
import '../cubit/create_reservation_states.dart';
import '../widgets/reservation_button.dart';
import '../widgets/reservation_header.dart';

class SelectClientPage extends StatelessWidget {
  const SelectClientPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateReservationCubit, CreateReservationStates>(
        builder: (context, state) {
      final cubit = CreateReservationCubit.get(context);
      return Form(
        key: cubit.clientPageKey,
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
                  onBack: context.pop,
                  title: AppStrings.selectClient.tr(),
                  subTitle: AppStrings.selectClientMsg.tr(),
                ),
                AppSize.s40.height,
                if (cubit.initialBranch == null)
                  /* -------------------------------------------------------------------------- */
                  /*                               Select Branches                              */
                  /* -------------------------------------------------------------------------- */
                  ConditionalBuilder(
                    condition: cubit.loadingBranches,
                    builder: (context) => ShimmerHelpers.getFieldShimmer(),
                    fallback: (context) => ItemsFieldSelector<Branch>(
                      fieldLabel: AppStrings.selectBranch.tr(),
                      values: cubit.availableBranches,
                      singleSelection: true,
                      showSelection: false,
                      validator: cubit.fieldsValidator,
                      controller: TextEditingController(
                          text: cubit.reservationObject.branch?.name),
                      selected: cubit.reservationObject.branch == null
                          ? []
                          : [cubit.reservationObject.branch!],
                      textBuilder: (b) => b.name,
                      onSave: (s) {
                        if (s.isNotEmpty) {
                          cubit.selectBranch(s.first);
                        }
                      },
                    ),
                  ),
                AppSize.s20.height,
                /* -------------------------------------------------------------------------- */
                /*                             Phone Number Field                             */
                /* -------------------------------------------------------------------------- */

                TextFormField(
                  keyboardType: TextInputType.phone,
                  controller: cubit.reservationObject.phoneController,
                  onChanged: cubit.onClientPhoneChanged,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(cubit.validPhoneLen),
                  ],
                  textInputAction: TextInputAction.next,
                  validator: cubit.fieldsValidator,
                  // autofocus: true,
                  decoration: InputDecoration(
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    labelText: AppStrings.phoneNumber.tr(),
                    hintText: cubit.phoneFieldHint,
                    suffixIcon: IconButton(
                      onPressed: () => cubit.getCustomer(),
                      icon: const Icon(
                        Ionicons.search,
                        color: ColorManager.primary,
                      ),
                    ),
                    prefixIcon: AppCountryPicker(
                      countryCode: cubit.countryCode,
                      phoneCode: cubit.phoneCode,
                      onChange: cubit.changeCountry,
                    ),
                    // prefix: Row(
                    //   mainAxisSize: MainAxisSize.min,
                    //   children: [
                    //     const Icon(
                    //       CupertinoIcons.phone,
                    //       color: ColorManager.grey2,
                    //     ),
                    //     Text("${cubit.reservationObject.countryCode} "),
                    //   ],
                    // ),
                  ),
                ),
                AppSize.s20.height,
                if (cubit.cuestomer != null) ...[
                  AppSize.s20.height,
                  GestureDetector(
                    onTap: () => context.push(
                      Routes.customerDetails,
                      extra: cubit.cuestomer!,
                    ),
                    child: Text(
                      cubit.cuestomer!.fullName,
                      style: context.textTheme.headlineMedium,
                    ),
                  ),
                  const SizedBox(height: AppSize.s10),
                  ConditionalBuilder(
                    condition: cubit.cuestomer!.dateOfBirth.year != 1,
                    builder: (context) => Text(
                      IntlFormatter.dateFormat(cubit.cuestomer!.dateOfBirth),
                      style: context.textTheme.labelMedium,
                    ),
                    fallback: (context) => Text("-- : -- : --"),
                  ),
                  if (cubit.cuestomer!.dateOfBirth.year != 1)
                    AppSize.s20.height,
                  for (var rotoosh in cubit.cuestomer!.lastRootoshes)
                    ServiceRootoshBuilder(
                      rootosh: rotoosh,
                      onTap: () => cubit.selectRootoch(rotoosh),
                      trailing: Checkbox(
                        value: cubit.checkRootroshSelected(rotoosh),
                        onChanged: (_) => cubit.selectRootoch(rotoosh),
                      ),
                    ),
                ],
                if (cubit.searchedClient && cubit.cuestomer == null) ...[
                  /* -------------------------------------------------------------------------- */
                  /*                                 Client Name                                */
                  /* -------------------------------------------------------------------------- */
                  TextFormField(
                    controller: cubit.reservationObject.clientNameController,
                    validator: cubit.fieldsValidator,
                    textInputAction: TextInputAction.next,
                    decoration: InputDecoration(
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      // labelText: AppStrings.clientFullName.tr(),
                      // label: Text(AppStrings.clientFullName.tr()),
                      hintText: AppStrings.clientFullName.tr(),
                    ),
                  ),
                  AppSize.s20.height,

                  /* -------------------------------------------------------------------------- */
                  /*                                 Birth date                                 */
                  /* -------------------------------------------------------------------------- */
                  GestureDetector(
                    onTap: () => DialogsHelper.showDatePicker(
                      context,
                      initialValue: cubit.reservationObject.date,
                      minimum: DateTime(1900),
                      onConfirm: cubit.setBirthDate,
                    ),
                    child: TextFormField(
                      enabled: false,
                      controller:
                          TextEditingController(text: cubit.birthdateString),
                      // validator: cubit.fieldsValidator,
                      decoration: InputDecoration(
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        labelText: AppStrings.birthdate.tr(),
                        hintText: "-- : -- : --",
                      ),
                    ),
                  ),
                ],
                AppSize.s40.height,
                /* -------------------------------------------------------------------------- */
                /*                                 Next Button                                */
                /* -------------------------------------------------------------------------- */
                ReservationButton(
                  text: AppStrings.next.tr(),
                  isFree: cubit.giftCoupon != null,
                  servicesCount: cubit.reservationObject.services.length,
                  totalCost: cubit.reservationObject.totalCost,
                  totalPeriod: cubit.reservationObject.totalDuration,
                  onPressed: cubit.reservationObject.branch == null
                      ? null
                      : cubit.goToServices,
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
