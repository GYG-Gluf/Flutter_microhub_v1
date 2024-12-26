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

import '../../../../domain/models/backend_models.dart';
import '../../../common/widgets/circular_image_picker.dart';
import '../cubit/create_service_cubit.dart';
import '../cubit/create_service_states.dart';

class CreateServiceView extends StatelessWidget {
  const CreateServiceView({super.key, required this.onCreateService});
  final Function(SystemService) onCreateService;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateServiceCubit(instance(), onCreateService),
      child: const _CreateServiceViewBuilder(),
    );
  }
}

class _CreateServiceViewBuilder extends StatelessWidget {
  const _CreateServiceViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateServiceCubit, CreateServiceStates>(
      builder: (context, state) {
        final cubit = CreateServiceCubit.get(context);
        return GestureDetector(
          onTap: FocusManager.instance.primaryFocus?.unfocus,
          child: Form(
            key: cubit.formKey,
            child: Scaffold(
              body: CustomScrollView(
                slivers: [
                  SliverAppBar(
                    title: Text(AppStrings.addService.tr()),
                  ),
                  SliverToBoxAdapter(child: AppSize.s20.height),
                  /* -------------------------------------------------------------------------- */
                  /*                                Service Icon                                */
                  /* -------------------------------------------------------------------------- */
                  SliverToBoxAdapter(
                    child: CircularImagePicker(
                      selected: cubit.serviceObject.icon,
                      onPick: cubit.onPickIcon,
                    ),
                  ),
                  SliverToBoxAdapter(child: AppSize.s20.height),
                  SliverToBoxAdapter(
                    child: Text(
                      AppStrings.uploadIcon.tr().toUpperCase(),
                      textAlign: TextAlign.center,
                      style: context.textTheme.labelSmall,
                    ),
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
                  /*                                 Price Field                                */
                  /* -------------------------------------------------------------------------- */
                  SliverToBoxAdapter(
                    child: TextFormField(
                      validator: cubit.fieldsValidator,
                      controller: cubit.serviceObject.price,
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        hintText: "00",
                        labelText: AppStrings.price.tr(),
                        suffix: Text(AppStrings.sar.tr()),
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
                  /*                            Rootosh NUmber Field                            */
                  /* -------------------------------------------------------------------------- */
                  SliverToBoxAdapter(
                    child: GestureDetector(
                      onTap: () => DialogsHelper.showNumbersPicker(
                        context,
                        max: 100,
                        onConfirm: cubit.setRootoshNumber,
                      ),
                      child: TextFormField(
                        // validator: cubit.fieldsValidator,
                        controller: cubit.serviceObject.rootoshNumber,
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        enabled: false,
                        decoration: InputDecoration(
                          labelText: AppStrings.rootoshNumber.tr(),
                          prefixIcon: const Icon(CupertinoIcons.number),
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
                        // validator: cubit.fieldsValidator,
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
                      text: cubit.btnText,
                      onPressed: cubit.activeButton
                          ? () => cubit.onCreateService(context)
                          : null,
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
