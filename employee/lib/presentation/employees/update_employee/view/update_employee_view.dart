import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/common/widgets/app_button.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di.dart';
import '../../../common/widgets/circular_image_picker.dart';
import '../../../common/widgets/items_selector_field.dart';
import '../../../common/widgets/shimmers.dart';
import '../../../resources/helpers.dart';
import '../cubit/update_employee_cubit.dart';
import '../cubit/update_employee_states.dart';

class UpdateEmployeeView extends StatelessWidget {
  const UpdateEmployeeView(
      {super.key, required this.employee, required this.onUpdateEmployee});
  final Employee employee;
  final Function(Employee) onUpdateEmployee;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => UpdateEmployeeCubit(
        employee,
        onUpdateEmployee,
        instance(),
        instance(),
        instance(),
        instance(),
      )
        ..getBranches()
        ..getEmployeePositions()
        ..getEmployeeTypes(),
      child: const _UpdateEmployeeViewBuilder(),
    );
  }
}

class _UpdateEmployeeViewBuilder extends StatelessWidget {
  const _UpdateEmployeeViewBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UpdateEmployeeCubit, UpdateEmployeeStates>(
      builder: (context, state) {
        final cubit = UpdateEmployeeCubit.get(context);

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
                  AppBar(title: Text(AppStrings.editEmployee.tr())),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                Personal Info                               */
                  /* -------------------------------------------------------------------------- */
                  _TitleBuilder(title: AppStrings.personalInfo.tr()),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                 Icon Picker                                */
                  /* -------------------------------------------------------------------------- */
                  Center(
                    child: CircularImagePicker(
                      url: cubit.employee.image,
                      selected: cubit.employeeObject.image,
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
                    controller: cubit.employeeObject.arNameController,
                    validator: cubit.fieldsValidator,
                    decoration: InputDecoration(
                      labelText: AppStrings.name.tr(),
                      hintText: AppStrings.name.tr(),
                    ),
                  ),
                  AppSize.s20.height,
                  // /* -------------------------------------------------------------------------- */
                  // /*                                English Name                                */
                  // /* -------------------------------------------------------------------------- */
                  // TextFormField(
                  //   textInputAction: TextInputAction.next,
                  //   controller: cubit.employeeObject.enNameController,
                  //   validator: cubit.fieldsValidator,
                  //   decoration: InputDecoration(
                  //     labelText: AppStrings.enName.tr(),
                  //     hintText: AppStrings.name.tr(),
                  //   ),
                  // ),
                  // AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                    Email                                   */
                  /* -------------------------------------------------------------------------- */
                  TextFormField(
                    textInputAction: TextInputAction.next,
                    controller: cubit.employeeObject.emailController,
                    validator: cubit.fieldsValidator,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: AppStrings.email.tr(),
                      hintText: AppStrings.email.tr(),
                    ),
                  ),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                Phone Number                                */
                  /* -------------------------------------------------------------------------- */
                  TextFormField(
                    textInputAction: TextInputAction.next,
                    controller: cubit.employeeObject.phoneController,
                    validator: cubit.fieldsValidator,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      prefix: Text("${cubit.employeeObject.countryCode} "),
                      labelText: AppStrings.phoneNumber.tr(),
                      hintText: AppStrings.phoneNumber.tr(),
                    ),
                  ),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                  Password                                  */
                  /* -------------------------------------------------------------------------- */
                  TextFormField(
                    textInputAction: TextInputAction.next,
                    controller: cubit.employeeObject.passwordController,
                    // validator: cubit.fieldsValidator,
                    keyboardType: TextInputType.visiblePassword,
                    decoration: InputDecoration(
                      labelText: AppStrings.password.tr(),
                      hintText: AppStrings.password.tr(),
                    ),
                  ),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                Working Info                                */
                  /* -------------------------------------------------------------------------- */
                  _TitleBuilder(title: AppStrings.workInfo.tr()),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                               Select Position                              */
                  /* -------------------------------------------------------------------------- */
                  ConditionalBuilder(
                    condition: cubit.loadingEmployeePositions,
                    builder: (context) => ShimmerHelpers.getFieldShimmer(),
                    fallback: (context) => ItemsFieldSelector<EmployeePosition>(
                      fieldLabel: AppStrings.employeePosition.tr(),
                      values: cubit.availableEmployeePositions,
                      validator: cubit.fieldsValidator,
                      singleSelection: true,
                      showSelection: false,
                      controller: cubit.employeeObject.positionController,
                      selected: cubit.employeeObject.position != null
                          ? [cubit.employeeObject.position!]
                          : [],
                      textBuilder: (b) => AppConstants.isArabic
                          ? b.positionInArabic
                          : b.positionInEnglish,
                      onRemoveItem: cubit.removeEmployeePosition,
                      onSave: (items) {
                        if (items.isNotEmpty) {
                          cubit.selectEmployeePosition(items.first);
                        }
                      },
                    ),
                  ),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                                Select Type                                 */
                  /* -------------------------------------------------------------------------- */
                  ConditionalBuilder(
                    condition: cubit.loadingEmployeeTypes,
                    builder: (context) => ShimmerHelpers.getFieldShimmer(),
                    fallback: (context) => ItemsFieldSelector<EmployeeType>(
                      fieldLabel: AppStrings.employeeType.tr(),
                      values: cubit.availableEmployeeTypes,
                      validator: cubit.fieldsValidator,
                      singleSelection: true,
                      showSelection: false,
                      controller: cubit.employeeObject.typeController,
                      selected: cubit.employeeObject.type != null
                          ? [cubit.employeeObject.type!]
                          : [],
                      textBuilder: (b) =>
                          AppConstants.isArabic ? b.arName : b.enName,
                      onRemoveItem: cubit.removeEmployeeType,
                      onSave: (items) {
                        if (items.isNotEmpty) {
                          cubit.selectEmployeeType(items.first);
                        }
                      },
                    ),
                  ),
                  AppSize.s20.height,
                  /* -------------------------------------------------------------------------- */
                  /*                               Select Branches                              */
                  /* -------------------------------------------------------------------------- */
                  ConditionalBuilder(
                    condition: cubit.loadingBranches,
                    builder: (context) => ShimmerHelpers.getFieldShimmer(),
                    fallback: (context) => ItemsFieldSelector<Branch>(
                      fieldLabel: AppStrings.selectBranch.tr(),
                      values: cubit.availableBranches,
                      validator: cubit.fieldsValidator,
                      singleSelection: true,
                      showSelection: false,
                      controller: cubit.employeeObject.branchController,
                      selected: cubit.employeeObject.branch != null
                          ? [cubit.employeeObject.branch!]
                          : [],
                      textBuilder: (b) => b.name,
                      onRemoveItem: cubit.removeBranch,
                      onSave: (items) {
                        if (items.isNotEmpty) {
                          cubit.selectBranch(items.first);
                        }
                      },
                    ),
                  ),
                  AppSize.s20.height,

                  /* -------------------------------------------------------------------------- */
                  /*                                Working Hours                               */
                  /* -------------------------------------------------------------------------- */
                  GestureDetector(
                    onTap: () => DialogsHelper.showNumbersPicker(
                      context,
                      max: 24,
                      onConfirm: cubit.setWorkingHours,
                    ),
                    child: TextFormField(
                      validator: cubit.fieldsValidator,
                      controller: cubit.employeeObject.workingHoursController,
                      textInputAction: TextInputAction.done,
                      enabled: false,
                      style: context.textTheme.titleMedium,
                      decoration: InputDecoration(
                        labelText: AppStrings.workingHours.tr(),
                        hintText: AppStrings.select.tr(),
                        suffixIcon: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: ColorManager.grey4,
                        ),
                      ),
                    ),
                  ),

                  /* -------------------------------------------------------------------------- */
                  /*                                   Button                                   */
                  /* -------------------------------------------------------------------------- */
                  AppSize.s50.height,
                  AppButton(
                    text: AppStrings.editEmployee.tr(),
                    onPressed: () => cubit.updateEmployee(context),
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

class _TitleBuilder extends StatelessWidget {
  const _TitleBuilder({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: AppPadding.p16,
      ),
      decoration: BoxDecoration(
        color: ColorManager.offWhite,
        borderRadius: BorderRadius.circular(AppSize.s10),
      ),
      child: Center(
        child: Text(
          title,
          style: context.textTheme.titleLarge,
        ),
      ),
    );
  }
}
