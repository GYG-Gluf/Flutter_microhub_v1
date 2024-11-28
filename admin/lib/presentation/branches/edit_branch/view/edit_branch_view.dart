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
import '../cubit/edit_branch_cubit.dart';
import '../cubit/edit_branch_states.dart';

class EditBranchView extends StatelessWidget {
  const EditBranchView({
    super.key,
    required this.branch,
    required this.onEditBranch,
  });
  final Branch branch;
  final Function(Branch) onEditBranch;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => EditBranchCubit(branch, onEditBranch, instance()),
      child: const _EditBranchViewBuilder(),
    );
  }
}

class _EditBranchViewBuilder extends StatelessWidget {
  const _EditBranchViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditBranchCubit, EditBranchStates>(
      builder: (context, state) {
        final cubit = EditBranchCubit.get(context);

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
                  AppBar(title: Text(AppStrings.editBranch.tr())),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                 Icon Picker                                */
                  /* -------------------------------------------------------------------------- */
                  Center(
                    child: CircularImagePicker(
                      selected: cubit.icon,
                      onPick: cubit.onPickIcon,
                      url: cubit.branch.image,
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
                  /*                                English Name                                */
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
                    text: AppStrings.editBranch.tr(),
                    onPressed: () => cubit.editBranch(context),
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
