import 'dart:io'; // ignore: unused_import

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/app_enums.dart';
import '../../../../app/constants.dart';
import '../../../../domain/usecases/backend/branches/branches_usecase.dart';
import '../../../../domain/usecases/backend/employee_position/get_employee_positions_usecase.dart';
import '../../../../domain/usecases/backend/employee_types/get_employee_types_usecase.dart';
import '../../../../domain/usecases/backend/employees/create_employee_usecase.dart';
import '../../../common/freezed/freezed.dart';
import '../../../resources/constants_manager.dart';
import '../../../resources/strings_manager.dart';
import 'create_employee_states.dart';

class CreateEmployeeCubit extends Cubit<CreateEmployeeStates> {
  CreateEmployeeCubit(
      this.branch,
      this.onCreateEmployee,
      this._createEmployeeUseCase,
      this._branchesUseCase,
      this._employeeTypesUseCase,
      this._employeePositionsUseCase)
      : super(CreateEmployeeInitState());
  final Branch? branch;
  final CreateEmployeeUseCase _createEmployeeUseCase;
  final BranchesUseCase _branchesUseCase;
  final EmployeeTypesUseCase _employeeTypesUseCase;
  final EmployeePositionsUseCase _employeePositionsUseCase;

  static CreateEmployeeCubit get(context) => BlocProvider.of(context);
  final Function(Employee) onCreateEmployee;
  final formKey = GlobalKey<FormState>();

  EmployeeObject employeeObject = EmployeeObject(
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    "+966",
    Constants.zero,
    null,
    null,
    null,
    null,
  );

  /* -------------------------------------------------------------------------- */
  /*                                On Pick Icon                                */
  /* -------------------------------------------------------------------------- */
  onPickIcon(dynamic file) {
    FocusManager.instance.primaryFocus?.unfocus();
    employeeObject = employeeObject.copyWith(image: file);
    emit(PickIconState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Position                                  */
  /* -------------------------------------------------------------------------- */
  selectEmployeePosition(EmployeePosition b) {
    FocusManager.instance.primaryFocus?.unfocus();
    employeeObject.positionController.text =
        AppConstants.isArabic ? b.positionInArabic : b.positionInEnglish;
    employeeObject = employeeObject.copyWith(position: b);
    emit(ChangeEmployeePositionState());
  }

  removeEmployeePosition(EmployeePosition b) {
    FocusManager.instance.primaryFocus?.unfocus();
    employeeObject.positionController.clear();
    employeeObject = employeeObject.copyWith(position: null);
    emit(ChangeEmployeePositionState());
  }

  /* -------------------------------------------------------------------------- */
  /*                               Employee Title                               */
  /* -------------------------------------------------------------------------- */
  selectEmployeeType(EmployeeType b) {
    FocusManager.instance.primaryFocus?.unfocus();
    employeeObject.typeController.text =
        AppConstants.isArabic ? b.arName : b.enName;

    employeeObject = employeeObject.copyWith(type: b);
    emit(ChangeEmployeeTypeState());
  }

  removeEmployeeType(EmployeeType b) {
    FocusManager.instance.primaryFocus?.unfocus();
    employeeObject.typeController.clear();
    employeeObject = employeeObject.copyWith(type: null);
    emit(ChangeEmployeeTypeState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Branch                                   */
  /* -------------------------------------------------------------------------- */
  selectBranch(Branch b) {
    FocusManager.instance.primaryFocus?.unfocus();
    employeeObject.branchController.text = b.name;
    employeeObject = employeeObject.copyWith(branch: b);
    emit(ChangeBranchState());
  }

  removeBranch(Branch b) {
    FocusManager.instance.primaryFocus?.unfocus();
    employeeObject.branchController.clear();
    employeeObject = employeeObject.copyWith(branch: null);
    emit(ChangeBranchState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                Working Hours                               */
  /* -------------------------------------------------------------------------- */
  setWorkingHours(int value) {
    FocusManager.instance.primaryFocus?.unfocus();
    employeeObject.workingHoursController.text = value.toString();
    employeeObject = employeeObject.copyWith(workingHours: value);
    emit(ChangeWorkingHoursState());
  }

  /* -------------------------------------------------------------------------- */
  /*                               On Create Type                               */
  /* -------------------------------------------------------------------------- */
  createEmployee(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final String name = employeeObject.arNameController.text.trim();
    /* ---------------------------------- Input --------------------------------- */
    final input = CreateEmployeeUseCaseInputs(
      arabicName: name,
      englishName: name,
      branch: branch?.id ?? employeeObject.branch!.id,
      position: employeeObject.position!.id,
      employeeType: employeeObject.type!.id,
      email: employeeObject.emailController.text.trim(),
      workingHours: employeeObject.workingHours,
      countryCode: employeeObject.countryCode,
      phoneNumber: employeeObject.phoneController.text.trim(),
      password: employeeObject.passwordController.text,
      image: employeeObject.image!,
    );
    /* ------------------------------ Call Use Case ----------------------------- */
    (await _createEmployeeUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (result) {
        PopupsManager.dismiss();
        onCreateEmployee.call(result);
        Navigator.pop(context);
      },
    );
  }

/* -------------------------------------------------------------------------- */
  /*                             Available Branches                             */
  /* -------------------------------------------------------------------------- */
  bool loadingBranches = false;
  List<Branch> availableBranches = [];
  getBranches() async {
    if (branch != null) return;
    loadingBranches = true;
    emit(GetBranchesLoadingState());
    final input = BranchesUseCaseInputs(
      page: 1,
      limit: 1000,
      sortBy: Constants.empty,
      order: SortType.DESC,
    );
    (await _branchesUseCase.execute(input)).fold(
      (failure) {
        loadingBranches = false;
        emit(GetBranchesErrorState());
      },
      (result) {
        availableBranches.addAll(result.items);
        loadingBranches = false;
        emit(GetBranchesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                    Types                                   */
  /* -------------------------------------------------------------------------- */
  bool loadingEmployeeTypes = false;
  List<EmployeeType> availableEmployeeTypes = [];
  getEmployeeTypes() async {
    loadingEmployeeTypes = true;
    emit(GetEmployeeTypesLoadingState());
    final input = EmployeeTypesUseCaseInputs(
      page: 1,
      limit: 1000,
      sortBy: Constants.empty,
      order: SortType.DESC,
    );
    (await _employeeTypesUseCase.execute(input)).fold(
      (failure) {
        loadingEmployeeTypes = false;
        emit(GetEmployeeTypesErrorState());
      },
      (result) {
        availableEmployeeTypes.addAll(result);
        loadingEmployeeTypes = false;
        emit(GetEmployeeTypesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Positions                                 */
  /* -------------------------------------------------------------------------- */
  bool loadingEmployeePositions = false;
  List<EmployeePosition> availableEmployeePositions = [];
  getEmployeePositions() async {
    loadingEmployeePositions = true;
    emit(GetEmployeePositionsLoadingState());
    final input = EmployeePositionsUseCaseInputs(
      page: 1,
      limit: 1000,
      sortBy: Constants.empty,
      order: SortType.DESC,
    );
    (await _employeePositionsUseCase.execute(input)).fold(
      (failure) {
        loadingEmployeePositions = false;
        emit(GetEmployeePositionsErrorState());
      },
      (result) {
        availableEmployeePositions.addAll(result);
        loadingEmployeePositions = false;
        emit(GetEmployeePositionsSuccessState());
      },
    );
  }

  bool get activeButton => employeeObject.image != null;
  String get btnText => employeeObject.image == null
      ? AppStrings.uploadImage.tr()
      : AppStrings.addEmployee.tr();
  /* -------------------------------------------------------------------------- */
  /*                                  Validator                                 */
  /* -------------------------------------------------------------------------- */
  String? fieldsValidator(String? val) =>
      val == null || val.trim().isEmpty ? AppStrings.requiredMsg.tr() : null;
}
