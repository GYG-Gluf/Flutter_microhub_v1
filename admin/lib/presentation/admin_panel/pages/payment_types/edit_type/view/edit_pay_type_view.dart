import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../domain/models/backend_models.dart';
import '../../../../../common/widgets/circular_image_picker.dart';
import '../cubit/edit_pay_type_cubit.dart';
import '../cubit/edit_pay_type_states.dart';

class EditPaymentTypeView extends StatelessWidget {
  const EditPaymentTypeView({
    super.key,
    required this.type,
    required this.onEditType,
    required this.onDeleteMethod,
  });
  final PaymentMethod type;
  final Function(PaymentMethod) onEditType;
  final Function(PaymentMethod) onDeleteMethod;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EditPaymentTypeCubit(
        type,
        onEditType,
        onDeleteMethod,
        instance(),
        instance(),
      ),
      child: const _EditPaymentTypeViewBuilder(),
    );
  }
}

class _EditPaymentTypeViewBuilder extends StatelessWidget {
  const _EditPaymentTypeViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditPaymentTypeCubit, EditPaymentTypeStates>(
      builder: (context, state) {
        final cubit = EditPaymentTypeCubit.get(context);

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
                  AppBar(title: Text(AppStrings.editMethod.tr())),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                 Icon Picker                                */
                  /* -------------------------------------------------------------------------- */
                  Center(
                    child: CircularImagePicker(
                      selected: cubit.icon,
                      onPick: cubit.onPickIcon,
                      url: cubit.type.image,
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
                      hintText: AppStrings.typeName.tr(),
                      labelText: AppStrings.arName.tr(),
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
                      hintText: AppStrings.typeName.tr(),
                      labelText: AppStrings.enName.tr(),
                    ),
                  ),
                  AppSize.s50.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                   Button                                   */
                  /* -------------------------------------------------------------------------- */
                  AppButton(
                    text: AppStrings.editMethod.tr(),
                    onPressed: () => cubit.editMethod(context),
                  ),
                  AppSize.s30.height,
                  AppButton(
                    text: AppStrings.remove.tr(),
                    background: ColorManager.red,
                    onPressed: () => cubit.deleteMethod(context),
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
