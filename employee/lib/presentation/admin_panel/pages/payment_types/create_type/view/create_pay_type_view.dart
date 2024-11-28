import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../domain/models/backend_models.dart';
import '../../../../../common/widgets/circular_image_picker.dart';
import '../cubit/create_pay_type_cubit.dart';
import '../cubit/create_pay_type_states.dart';

class CreatePaymentTypeView extends StatelessWidget {
  const CreatePaymentTypeView({super.key, required this.onCreateType});
  final Function(PaymentMethod) onCreateType;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreatePaymentTypeCubit(onCreateType, instance()),
      child: const _CreatePaymentTypeViewBuilder(),
    );
  }
}

class _CreatePaymentTypeViewBuilder extends StatelessWidget {
  const _CreatePaymentTypeViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreatePaymentTypeCubit, CreatePaymentTypeStates>(
      builder: (context, state) {
        final cubit = CreatePaymentTypeCubit.get(context);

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
                  AppBar(title: Text(AppStrings.addMethod.tr())),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                 Icon Picker                                */
                  /* -------------------------------------------------------------------------- */
                  Center(
                    child: CircularImagePicker(
                      selected: cubit.icon,
                      onPick: cubit.onPickIcon,
                    ),
                  ),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                 Arabic Name                                */
                  /* -------------------------------------------------------------------------- */
                  TextFormField(
                    textInputAction: TextInputAction.next,
                    controller: cubit.arNameController,
                    validator: cubit.fieldsValidator,
                    decoration: InputDecoration(
                      labelText: AppStrings.arName.tr(),
                      hintText: AppStrings.methodName.tr(),
                    ),
                  ),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                English Name                                */
                  /* -------------------------------------------------------------------------- */
                  TextFormField(
                    textInputAction: TextInputAction.done,
                    controller: cubit.enNameController,
                    validator: cubit.fieldsValidator,
                    decoration: InputDecoration(
                      hintText: AppStrings.methodName.tr(),
                      labelText: AppStrings.enName.tr(),
                    ),
                  ),
                  AppSize.s50.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                   Button                                   */
                  /* -------------------------------------------------------------------------- */
                  AppButton(
                    text: cubit.btnText,
                    onPressed: cubit.activeButton
                        ? () => cubit.createType(context)
                        : null,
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
