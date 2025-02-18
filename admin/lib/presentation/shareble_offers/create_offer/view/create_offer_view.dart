import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/common/widgets/shimmers.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../common/widgets/items_selector_field.dart';
import '../../../common/widgets/price_discount_builder.dart';
import '../../../resources/helpers.dart';
import '../cubit/create_offer_cubit.dart';
import '../cubit/create_offer_states.dart';

class CreateSharableOfferView extends StatelessWidget {
  const CreateSharableOfferView({super.key, required this.onCreateType});
  final Function(Offer) onCreateType;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateSharableOfferCubit(
        onCreateType,
        instance(),
        instance(),
        instance(),
      )..init(),
      child: const _CreateSharableOfferViewBuilder(),
    );
  }
}

class _CreateSharableOfferViewBuilder extends StatelessWidget {
  const _CreateSharableOfferViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateSharableOfferCubit, CreateSharableOfferStates>(
      builder: (context, state) {
        final cubit = CreateSharableOfferCubit.get(context);

        return Form(
          key: cubit.formKey,
          child: Scaffold(
            body: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                horizontal: AppPadding.p20,
                vertical: AppPadding.p40,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /* -------------------------------------------------------------------------- */
                  /*                                  App Bar                                   */
                  /* -------------------------------------------------------------------------- */
                  AppBar(title: Text(AppStrings.addSharableOffer.tr())),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                 Arabic Name                                */
                  /* -------------------------------------------------------------------------- */
                  TextFormField(
                    textInputAction: TextInputAction.next,
                    controller: cubit.offerObject.arNameController,
                    validator: cubit.fieldsValidator,
                    decoration: InputDecoration(
                      labelText: AppStrings.offerName.tr(),
                      hintText: AppStrings.name.tr(),
                    ),
                  ),
                  AppSize.s20.height,
                  // /* -------------------------------------------------------------------------- */
                  // /*                                English Name                                */
                  // /* -------------------------------------------------------------------------- */
                  // TextFormField(
                  //   controller: cubit.offerObject.enNameController,
                  //   textInputAction: TextInputAction.next,
                  //   validator: cubit.fieldsValidator,
                  //   decoration: InputDecoration(
                  //     labelText: AppStrings.enName.tr(),
                  //     hintText: AppStrings.offerName.tr(),
                  //   ),
                  // ),
                  // AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                               Select Services                              */
                  /* -------------------------------------------------------------------------- */
                  ConditionalBuilder(
                    condition: cubit.loadingServices,
                    builder: (context) => ShimmerHelpers.getFieldShimmer(),
                    fallback: (context) => ItemsFieldSelector<SystemService>(
                      fieldLabel: AppStrings.selectServices.tr(),
                      values: cubit.availableServices,
                      selected: cubit.offerObject.services,
                      validator: cubit.servicesValidator,
                      textBuilder: (b) =>
                          AppConstants.isArabic ? b.arName : b.enName,
                      onRemoveItem: cubit.removeService,
                      onSave: cubit.saveServices,
                    ),
                  ),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                               Select Branches                              */
                  /* -------------------------------------------------------------------------- */
                  ConditionalBuilder(
                    condition: cubit.loadingBranches,
                    builder: (context) => ShimmerHelpers.getFieldShimmer(),
                    fallback: (context) => ItemsFieldSelector<Branch>(
                      fieldLabel: AppStrings.selectBranch.tr(),
                      values: cubit.availableBranches,
                      validator: cubit.branchesValidator,
                      selected: cubit.offerObject.branches,
                      textBuilder: (b) => b.name,
                      onRemoveItem: cubit.removeBranch,
                      onSave: cubit.saveBranches,
                    ),
                  ),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                              SharableOffer Percentage                              */
                  /* -------------------------------------------------------------------------- */

                  GestureDetector(
                    onTap: () => DialogsHelper.showPercentagePicker(
                      context,
                      onConfirm: cubit.setPercentage,
                    ),
                    child: TextFormField(
                      validator: cubit.fieldsValidator,
                      controller: cubit.offerObject.percentageController,
                      textInputAction: TextInputAction.done,
                      enabled: false,
                      style: context.textTheme.titleMedium,
                      decoration: InputDecoration(
                        labelText: AppStrings.selectOfferPercent.tr(),
                        hintText: AppStrings.select.tr(),
                        suffixIcon: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: ColorManager.grey4,
                        ),
                      ),
                    ),
                  ),
                  AppSize.s20.height,
                  if (cubit.offerObject.totalValue != 0) ...[
                    PriceDiscountBuilderEditable(
                      priceValue: cubit.offerObject.totalValue.toString() ?? '',
                      discountValue:
                          cubit.offerObject.totalAfterDiscount.toString(),
                      onDiscountChanged: (value) => cubit.calculatePercentage(
                          cubit.offerObject.totalValue,
                          double.tryParse(value) ?? 0),
                    ),
                    AppSize.s20.height,
                  ],
                  /* -------------------------------------------------------------------------- */
                  /*                              Starts At Field                               */
                  /* -------------------------------------------------------------------------- */
                  Row(
                    children: [
                      /* ---------------------------------- Date ---------------------------------- */
                      Expanded(
                        flex: 2,
                        child: GestureDetector(
                          onTap: () => DialogsHelper.showDatePicker(
                            context,
                            initialValue: cubit.offerObject.startsDate,
                            onConfirm: cubit.setStartDate,
                          ),
                          child: TextFormField(
                            validator: cubit.fieldsValidator,
                            controller: cubit.offerObject.startsDateController,
                            textInputAction: TextInputAction.done,
                            enabled: false,
                            style: context.textTheme.titleMedium,
                            decoration: InputDecoration(
                              labelText: AppStrings.startDate.tr(),
                              hintText: "-- : -- : --",
                              // prefixIcon: const Icon(CupertinoIcons.calendar),
                              suffixIcon: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: ColorManager.grey4,
                              ),
                            ),
                          ),
                        ),
                      ),
                      AppSize.s10.width,
                      /* ---------------------------------- Time ---------------------------------- */
                      Expanded(
                        child: GestureDetector(
                          onTap: () => DialogsHelper.showTimePicker(
                            context,
                            initialValue: cubit.offerObject.startsTime,
                            onConfirm: cubit.setStartTime,
                          ),
                          child: TextFormField(
                            validator: cubit.fieldsValidator,
                            controller: cubit.offerObject.startsTimeController,
                            textInputAction: TextInputAction.done,
                            enabled: false,
                            style: context.textTheme.titleMedium,
                            decoration: InputDecoration(
                              labelText: AppStrings.startTime.tr(),
                              hintText: "-- : --",
                              suffixIcon: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: ColorManager.grey4,
                              ),
                              // prefixIcon: const Icon(CupertinoIcons.clock),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  AppSize.s20.height,

                  /* -------------------------------------------------------------------------- */
                  /*                              Expires At Field                              */
                  /* -------------------------------------------------------------------------- */
                  Row(
                    children: [
                      /* ---------------------------------- Date ---------------------------------- */
                      Expanded(
                        flex: 2,
                        child: GestureDetector(
                          onTap: () => DialogsHelper.showDatePicker(
                            context,
                            initialValue: cubit.offerObject.expiresDate,
                            onConfirm: cubit.setEndtDate,
                          ),
                          child: TextFormField(
                            validator: cubit.fieldsValidator,
                            controller: cubit.offerObject.expiresDateController,
                            textInputAction: TextInputAction.done,
                            enabled: false,
                            style: context.textTheme.titleMedium,
                            decoration: InputDecoration(
                              labelText: AppStrings.endDate.tr(),
                              hintText: "-- : -- : --",
                              // prefixIcon: const Icon(CupertinoIcons.calendar),
                              suffixIcon: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: ColorManager.grey4,
                              ),
                            ),
                          ),
                        ),
                      ),
                      AppSize.s10.width,
                      /* ---------------------------------- Time ---------------------------------- */
                      Expanded(
                        child: GestureDetector(
                          onTap: () => DialogsHelper.showTimePicker(
                            context,
                            initialValue: cubit.offerObject.expiresTime,
                            onConfirm: cubit.setEndTime,
                          ),
                          child: TextFormField(
                            validator: cubit.fieldsValidator,
                            controller: cubit.offerObject.expiresTimeController,
                            textInputAction: TextInputAction.done,
                            enabled: false,
                            style: context.textTheme.titleMedium,
                            decoration: InputDecoration(
                              labelText: AppStrings.endTime.tr(),
                              hintText: "-- : --",
                              suffixIcon: const Icon(
                                Icons.keyboard_arrow_down_rounded,
                                color: ColorManager.grey4,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  /* -------------------------------------------------------------------------- */
                  /*                                   Button                                   */
                  /* -------------------------------------------------------------------------- */
                  AppSize.s50.height,
                  Center(
                    child: AppButton(
                      text: AppStrings.addSharableOffer.tr(),
                      onPressed: () => DialogsHelper.showActionConfirm(
                        context,
                        message: AppStrings.addSharableOffer.tr(),
                        onConfirm: () => cubit.createSharableOffer(context),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
