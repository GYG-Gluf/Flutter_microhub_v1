import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../common/widgets/circular_image_picker.dart';
import '../cubit/create_branch_cubit.dart';
import '../cubit/create_branch_states.dart';

class CreateBranchView extends StatelessWidget {
  const CreateBranchView({super.key, required this.onCreateBranch});
  final Function(Branch) onCreateBranch;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateBranchCubit(onCreateBranch, instance()),
      child: const _CreateBranchViewBuilder(),
    );
  }
}

class _CreateBranchViewBuilder extends StatelessWidget {
  const _CreateBranchViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateBranchCubit, CreateBranchStates>(
      builder: (context, state) {
        final cubit = CreateBranchCubit.get(context);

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
                  AppBar(title: Text(AppStrings.addBranch.tr())),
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
                  AppSize.s10.height,
                  Center(
                    child: Text(
                      AppStrings.uploadImage.tr(),
                      style: context.textTheme.labelMedium,
                    ),
                  ),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                 Arabic Name                                */
                  /* -------------------------------------------------------------------------- */
                  TextFormField(
                    textInputAction: TextInputAction.next,
                    controller: cubit.nameController,
                    validator: cubit.fieldsValidator,
                    decoration: InputDecoration(
                      labelText: AppStrings.branchName.tr(),
                      hintText: AppStrings.branchName.tr(),
                    ),
                  ),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                               Location Field                               */
                  /* -------------------------------------------------------------------------- */
                  TextFormField(
                    textInputAction: TextInputAction.done,
                    controller: cubit.locationController,
                    validator: cubit.fieldsValidator,
                    decoration: InputDecoration(
                      hintText: AppStrings.locationLink.tr(),
                      labelText: AppStrings.locationLink.tr(),
                    ),
                  ),
                  AppSize.s50.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                   Button                                   */
                  /* -------------------------------------------------------------------------- */
                  AppButton(
                    text: cubit.btnText,
                    onPressed: cubit.activeButton
                        ? () => cubit.createBranch(context)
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
