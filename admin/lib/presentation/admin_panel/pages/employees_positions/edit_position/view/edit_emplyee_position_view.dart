import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../app/app_enums.dart';
import '../../../../../../domain/models/backend_models.dart';
import '../../../../../common/widgets/items_selector_field.dart';
import '../cubit/edit_emplyee_position_cubit.dart';
import '../cubit/edit_emplyee_position_states.dart';

class EditEmployeePositionView extends StatelessWidget {
  const EditEmployeePositionView({
    super.key,
    required this.position,
    required this.onEditPosition,
    required this.onDeletePosition,
  });
  final EmployeePosition position;
  final Function(EmployeePosition) onEditPosition;
  final Function(EmployeePosition) onDeletePosition;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EditEmployeePositionCubit(
        position,
        onEditPosition,
        onDeletePosition,
        instance(),
        instance(),
      ),
      child: const _EditEmployeePositionViewBuilder(),
    );
  }
}

class _EditEmployeePositionViewBuilder extends StatelessWidget {
  const _EditEmployeePositionViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditEmployeePositionCubit, EditEmployeePositionStates>(
      builder: (context, state) {
        final cubit = EditEmployeePositionCubit.get(context);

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
                  AppBar(title: Text(AppStrings.editPosition.tr())),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                  User Role                                 */
                  /* -------------------------------------------------------------------------- */
                  ItemsFieldSelector<UserRole>(
                    fieldLabel: AppStrings.role.tr(),
                    values: UserRole.values,
                    selected: [cubit.userRole!],
                    textBuilder: (role) => role.name,
                    validator: cubit.fieldsValidator,
                    singleSelection: true,
                    controller:
                        TextEditingController(text: cubit.userRole.name),
                    showSelection: false,
                    onSave: (result) {
                      if (result.isNotEmpty) {
                        cubit.selectRole(result.first);
                      }
                    },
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
                    text: AppStrings.editPosition.tr(),
                    onPressed: () => cubit.editType(context),
                  ),
                  AppSize.s30.height,
                  AppButton(
                    text: AppStrings.remove.tr(),
                    background: ColorManager.red,
                    onPressed: () => cubit.deletePosition(context),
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
