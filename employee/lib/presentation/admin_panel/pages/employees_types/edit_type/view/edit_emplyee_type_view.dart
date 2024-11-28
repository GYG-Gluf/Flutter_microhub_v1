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
import '../cubit/edit_emplyee_type_cubit.dart';
import '../cubit/edit_emplyee_type_states.dart';

class EditEmployeeTypeView extends StatelessWidget {
  const EditEmployeeTypeView({
    super.key,
    required this.type,
    required this.onEditType,
    required this.onDeleteType,
  });
  final EmployeeType type;
  final Function(EmployeeType) onEditType;
  final Function(EmployeeType) onDeleteType;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EditEmployeeTypeCubit(
        type,
        onEditType,
        onDeleteType,
        instance(),
        instance(),
      ),
      child: const _EditEmployeeTypeViewBuilder(),
    );
  }
}

class _EditEmployeeTypeViewBuilder extends StatelessWidget {
  const _EditEmployeeTypeViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditEmployeeTypeCubit, EditEmployeeTypeStates>(
      builder: (context, state) {
        final cubit = EditEmployeeTypeCubit.get(context);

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
                  AppBar(title: Text(AppStrings.editType.tr())),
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
                    text: AppStrings.editType.tr(),
                    onPressed: () => cubit.editType(context),
                  ),
                  AppSize.s30.height,
                  AppButton(
                    text: AppStrings.remove.tr(),
                    background: ColorManager.red,
                    onPressed: () => cubit.deleteType(context),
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
