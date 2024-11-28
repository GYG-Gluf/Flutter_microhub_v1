import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/resources/helpers.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../domain/models/backend_models.dart';
import '../../../../common/widgets/circular_image_picker.dart';
import '../../../../common/widgets/items_selector_field.dart';
import '../../../../common/widgets/shimmers.dart';
import '../../../../resources/constants_manager.dart';
import '../cubit/create_rootosh_cubit.dart';
import '../cubit/create_rootosh_states.dart';

class CreateServiceRootoshView extends StatelessWidget {
  const CreateServiceRootoshView(
      {super.key, required this.onCreateRootosh, required this.service});
  final SystemService service;
  final Function(Rootosh) onCreateRootosh;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateRootoshCubit(
        service,
        instance(),
        onCreateRootosh,
      ),
      child: const _CreateRootoshViewBuilder(),
    );
  }
}

class _CreateRootoshViewBuilder extends StatelessWidget {
  const _CreateRootoshViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateRootoshCubit, CreateRootoshStates>(
      builder: (context, state) {
        final cubit = CreateRootoshCubit.get(context);
        return GestureDetector(
          onTap: FocusManager.instance.primaryFocus?.unfocus,
          child: Form(
            key: cubit.formKey,
            child: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SliverAppBar(
                    title: Text(AppStrings.addRootosh.tr()),
                  ),
                  SliverToBoxAdapter(child: AppSize.s20.height),
                  /* -------------------------------------------------------------------------- */
                  /*                              Arabic Name Field                             */
                  /* -------------------------------------------------------------------------- */
                  SliverToBoxAdapter(
                    child: TextFormField(
                      validator: cubit.fieldsValidator,
                      textInputAction: TextInputAction.next,
                      controller: cubit.serviceObject.arName,
                      decoration: InputDecoration(
                        hintText: AppStrings.arName.tr(),
                        labelText: AppStrings.arName.tr(),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: AppSize.s20.height),
                  /* -------------------------------------------------------------------------- */
                  /*                             English Name Field                             */
                  /* -------------------------------------------------------------------------- */
                  SliverToBoxAdapter(
                    child: TextFormField(
                      validator: cubit.fieldsValidator,
                      textInputAction: TextInputAction.next,
                      controller: cubit.serviceObject.enName,
                      decoration: InputDecoration(
                        hintText: AppStrings.enName.tr(),
                        labelText: AppStrings.enName.tr(),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: AppSize.s20.height),

                  /* -------------------------------------------------------------------------- */
                  /*                              Description Field                             */
                  /* -------------------------------------------------------------------------- */
                  SliverToBoxAdapter(
                    child: TextFormField(
                      validator: cubit.fieldsValidator,
                      textInputAction: TextInputAction.next,
                      controller: cubit.descriptionController,
                      decoration: InputDecoration(
                        hintText: AppStrings.description.tr(),
                        labelText: AppStrings.description.tr(),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: AppSize.s20.height),

                  /* -------------------------------------------------------------------------- */
                  /*                             Service Time Field                             */
                  /* -------------------------------------------------------------------------- */
                  SliverToBoxAdapter(
                    child: GestureDetector(
                      onTap: () => DialogsHelper.showDurationPicker(
                        context,
                        initialValue: cubit.serviceObject.servicePeriodDuration,
                        onConfirm: cubit.setServiceDuration,
                      ),
                      child: TextFormField(
                        validator: cubit.fieldsValidator,
                        controller: cubit.serviceObject.servicePeriod,
                        keyboardType: TextInputType.name,
                        textInputAction: TextInputAction.next,
                        enabled: false,
                        decoration: InputDecoration(
                          hintText: "00",
                          labelText: AppStrings.selectServiceTime.tr(),
                          suffix: Text(AppStrings.hour.tr()),
                          prefixIcon: const Icon(CupertinoIcons.clock),
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: AppSize.s20.height),

                  /* -------------------------------------------------------------------------- */
                  /*                              Available Monthes                             */
                  /* -------------------------------------------------------------------------- */
                  SliverToBoxAdapter(
                    child: GestureDetector(
                      onTap: () => DialogsHelper.showNumbersPicker(
                        context,
                        max: 100,
                        onConfirm: cubit.setMonthsToExpire,
                      ),
                      child: TextFormField(
                        validator: cubit.fieldsValidator,
                        controller: cubit.serviceObject.expiresAt,
                        textInputAction: TextInputAction.done,
                        enabled: false,
                        decoration: InputDecoration(
                          labelText: AppStrings.monthsToExpire.tr(),
                          prefixIcon: const Icon(CupertinoIcons.calendar),
                        ),
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(child: AppSize.s50.height),
                  /* -------------------------------------------------------------------------- */
                  /*                                   Button                                   */
                  /* -------------------------------------------------------------------------- */
                  SliverToBoxAdapter(
                    child: AppButton(
                      text: AppStrings.addRootosh.tr(),
                      onPressed: () => cubit.onCreateRootosh(context),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: SafeArea(
                      top: false,
                      child: AppSize.s40.height,
                    ),
                  ),
                ]
                    .map(
                      (child) => SliverPadding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppPadding.p15,
                        ),
                        sliver: child,
                      ),
                    )
                    .toList(),
              ),
            ),
          ),
        );
      },
    );
  }
}
