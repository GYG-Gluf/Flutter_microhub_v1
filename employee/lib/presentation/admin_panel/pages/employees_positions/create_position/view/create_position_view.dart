import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/common/widgets/items_selector_field.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../domain/models/backend_models.dart';
import '../cubit/create_position_cubit.dart';
import '../cubit/create_position_states.dart';

class CreateEmployeePositionView extends StatelessWidget {
  const CreateEmployeePositionView({super.key, required this.onCreateType});
  final Function(EmployeePosition) onCreateType;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CreateEmployeePositionCubit(onCreateType, instance()),
      child: const _CreateEmployeePositionViewBuilder(),
    );
  }
}

class _CreateEmployeePositionViewBuilder extends StatelessWidget {
  const _CreateEmployeePositionViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateEmployeePositionCubit,
        CreateEmployeePositionStates>(
      builder: (context, state) {
        final cubit = CreateEmployeePositionCubit.get(context);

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
                  AppBar(title: Text(AppStrings.addPosition.tr())),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                  User Role                                 */
                  /* -------------------------------------------------------------------------- */
                  ItemsFieldSelector<UserRole>(
                    fieldLabel: AppStrings.role.tr(),
                    values: UserRole.values,
                    selected: cubit.userRole == null ? [] : [cubit.userRole!],
                    textBuilder: (role) => role.name,
                    validator: cubit.fieldsValidator,
                    singleSelection: true,
                    controller:
                        TextEditingController(text: cubit.userRole?.name),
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
                    text: AppStrings.addPosition.tr(),
                    onPressed: () => cubit.createType(context),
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
