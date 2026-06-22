import 'dart:io';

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
import '../../../../domain/usecases/backend/employees/update_employee_usecase.dart';
import '../../../common/freezed/freezed.dart';
import '../../../resources/constants_manager.dart';
import '../../../resources/strings_manager.dart';
import 'update_employee_states.dart';

class UpdateEmployeeCubit extends Cubit<UpdateEmployeeStates> {
  UpdateEmployeeCubit(
      this.employee,
      this.onUpdateEmployee,
      this._updateEmployeeUseCase,
      this._branchesUseCase,
      this._employeeTypesUseCase,
      this._employeePositionsUseCase)
      : super(UpdateEmployeeInitState());
  final Employee employee;
  final UpdateEmployeeUseCase _updateEmployeeUseCase;
  final BranchesUseCase _branchesUseCase;
  final EmployeeTypesUseCase _employeeTypesUseCase;
  final EmployeePositionsUseCase _employeePositionsUseCase;

  static UpdateEmployeeCubit get(context) => BlocProvider.of(context);
  final Function(Employee) onUpdateEmployee;
  final formKey = GlobalKey<FormState>();

  late EmployeeObject employeeObject = EmployeeObject(
    TextEditingController(text: employee.enName),
    TextEditingController(text: employee.enName),
    TextEditingController(text: employee.email),
    TextEditingController(text: employee.phoneNumber),
    TextEditingController(),
    TextEditingController(text: employee.workingHours),
    TextEditingController(text: employee.branch?.name),
    TextEditingController(text: employee.type?.enName),
    TextEditingController(text: employee.position?.positionInEnglish),
    employee.countryCode,
    int.tryParse(employee.workingHours) ?? 0,
    employee.branch,     // تم التعديل هنا: إعطاء قيمة الفرع الحالي بدل null
    employee.type,       // تم التعديل هنا: إعطاء نوع العمل الحالي بدل null
    employee.position,   // تم التعديل هنا: إعطاء المنصب الحالي بدل null
    null,
  );

  /* -------------------------------------------------------------------------- */
  /* On Pick Icon                                */
  /* -------------------------------------------------------------------------- */
  onPickIcon(dynamic file) {
    employeeObject = employeeObject.copyWith(image: file);
    emit(PickIconState());
  }

  /* -------------------------------------------------------------------------- */
  /* Position                                  */
  /* -------------------------------------------------------------------------- */
  selectEmployeePosition(EmployeePosition b) {
    employeeObject.positionController.text =
        AppConstants.isArabic ? b.positionInArabic : b.positionInEnglish;
    employeeObject = employeeObject.copyWith(position: b);
    emit(ChangeEmployeePositionState());
  }

  removeEmployeePosition(EmployeePosition b) {
    employeeObject.positionController.clear();
    employeeObject = employeeObject.copyWith(position: null);
    emit(ChangeEmployeePositionState());
  }

  /* -------------------------------------------------------------------------- */
  /* Employee Title                               */
  /* -------------------------------------------------------------------------- */
  selectEmployeeType(EmployeeType b) {
    employeeObject.typeController.text =
        AppConstants.isArabic ? b.arName : b.enName;

    employeeObject = employeeObject.copyWith(type: b);
    emit(ChangeEmployeeTypeState());
  }

  removeEmployeeType(EmployeeType b) {
    employeeObject.typeController.clear();
    employeeObject = employeeObject.copyWith(type: null);
    emit(ChangeEmployeeTypeState());
  }

  /* -------------------------------------------------------------------------- */
  /* Branch                                   */
  /* -------------------------------------------------------------------------- */
  selectBranch(Branch b) {
    employeeObject.branchController.text = b.name;
    employeeObject = employeeObject.copyWith(branch: b);
    emit(ChangeBranchState());
  }

  removeBranch(Branch b) {
    employeeObject.branchController.clear();
    employeeObject = employeeObject.copyWith(branch: null);
    emit(ChangeBranchState());
  }

  /* -------------------------------------------------------------------------- */
  /* Working Hours                                */
  /* -------------------------------------------------------------------------- */
  setWorkingHours(int value) {
    employeeObject.workingHoursController.text = value.toString();
    employeeObject = employeeObject.copyWith(workingHours: value);
    emit(ChangeWorkingHoursState());
  }

  /* -------------------------------------------------------------------------- */
  /* On Create Type                               */
  /* -------------------------------------------------------------------------- */
  updateEmployee(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final String name = employeeObject.arNameController.text.trim();
    /* ---------------------------------- Input --------------------------------- */
    final input = UpdateEmployeeUseCaseInputs(
      id: employee.id,
      arabicName: name,
      englishName: name,
      // تم التعديل هنا للحماية من الانهيار إذا لم يتم تغيير القوائم
      branch: employeeObject.branch?.id ?? employee.branch?.id ?? '',
      position: employeeObject.position?.id ?? employee.position?.id ?? '',
      employeeType: employeeObject.type?.id ?? employee.type?.id ?? '',
      email: employeeObject.emailController.text.trim(),
      workingHours: employeeObject.workingHours,
      countryCode: employeeObject.countryCode,
      phoneNumber: employeeObject.phoneController.text.trim(),
      password: employeeObject.passwordController.text,
      image: employeeObject.image,
    );
    /* ------------------------------ Call Use Case ----------------------------- */
    (await _updateEmployeeUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (result) {
        PopupsManager.showSuccessDialog(AppStrings.updatedSuccessfully.tr());
        onUpdateEmployee.call(result);
        Navigator.pop(context);
      },
    );
  }

/* -------------------------------------------------------------------------- */
  /* Available Branches                             */
  /* -------------------------------------------------------------------------- */
  bool loadingBranches = false;
  List<Branch> availableBranches = [];
  getBranches() async {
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
        for (var b in availableBranches) {
          if (b.id == employee.branch?.id) {
            selectBranch(b);
          }
        }
        emit(GetBranchesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /* Types                                   */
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
        for (var b in availableEmployeeTypes) {
          if (b.id == employee.type?.id) {
            selectEmployeeType(b);
          }
        }
        emit(GetEmployeeTypesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /* Positions                                 */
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
        for (var b in availableEmployeePositions) {
          if (b.id == employee.position?.id) {
            selectEmployeePosition(b);
          }
        }
        emit(GetEmployeePositionsSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /* Validator                                 */
  /* -------------------------------------------------------------------------- */
  String? fieldsValidator(String? val) =>
      val == null || val.trim().isEmpty ? AppStrings.requiredMsg.tr() : null;
}