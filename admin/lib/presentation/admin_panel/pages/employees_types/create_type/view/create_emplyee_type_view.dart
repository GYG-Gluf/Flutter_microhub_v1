import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../domain/models/backend_models.dart';
import '../cubit/create_emplyee_type_cubit.dart';
import '../cubit/create_emplyee_type_states.dart';

class CreateEmployeeTypeView extends StatelessWidget {
  const CreateEmployeeTypeView({super.key, required this.onCreateType});
  final Function(EmployeeType) onCreateType;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateEmployeeTypeCubit(onCreateType, instance()),
      child: const _CreateEmployeeTypeViewBuilder(),
    );
  }
}

class _CreateEmployeeTypeViewBuilder extends StatelessWidget {
  const _CreateEmployeeTypeViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateEmployeeTypeCubit, CreateEmployeeTypeStates>(
      builder: (context, state) {
        final cubit = CreateEmployeeTypeCubit.get(context);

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
                  AppBar(title: Text(AppStrings.addType.tr())),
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
                    text: AppStrings.addType.tr(),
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
