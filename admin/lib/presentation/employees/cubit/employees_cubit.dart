import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/app_enums.dart';
import '../../../app/constants.dart';
import '../../../domain/models/backend_models.dart';
import '../../../domain/usecases/backend/branches/branches_usecase.dart';
import '../../../domain/usecases/backend/employees/delete_employee_usecase.dart';
import '../../../domain/usecases/backend/employees/get_employee_usecase.dart';
import '../../../domain/usecases/backend/employees/update_employee_active_usecase.dart';
import '../../common/freezed/freezed.dart';
import '../../resources/helpers.dart';
import '../../resources/popups_manager.dart';
import 'employees_states.dart';

class EmployeesCubit extends Cubit<EmployeesStates> {
  EmployeesCubit(
    this._employeesUseCase,
    this._branchesUseCase,
    this._deleteEmployeeUseCase,
    this._updateEmployeeActiveUseCase,
    this.initialBranch,
  ) : super(EmployeesInitState());
  static EmployeesCubit get(context) => BlocProvider.of(context);
  final EmployeesUseCase _employeesUseCase;
  final BranchesUseCase _branchesUseCase;
  final DeleteEmployeeUseCase _deleteEmployeeUseCase;
  final UpdateEmployeeActiveUseCase _updateEmployeeActiveUseCase;
  final Branch? initialBranch;
  final List<Employee> employees = [];
  PaginationObject _paginationObject = PaginationObject(
    10,
    0,
    false,
    Constants.empty,
    SortType.DESC,
    null,
    null,
    null,
    null,
  );

  onRefresh() {
    employees.clear();
    _paginationObject = _paginationObject.copyWith(
      currentPage: 0,
      reachedMaxPages: false,
    );
    getEmployees();
  }

  onTextSearch(String text) {
    _paginationObject = _paginationObject.copyWith(filterText: text);
    onRefresh();
  }

  /* -------------------------------------------------------------------------- */
  /*                                Get Employees                               */
  /* -------------------------------------------------------------------------- */
  bool loadingEmployees = false;
  getEmployees() async {
    if (_paginationObject.reachedMaxPages || loadingEmployees) return;

    _paginationObject = _paginationObject.copyWith(
      currentPage: _paginationObject.currentPage + 1,
    );
    loadingEmployees = true;
    emit(GetEmployeesLoadingState());

    final input = EmployeesUseCaseInputs(
      page: _paginationObject.currentPage,
      limit: _paginationObject.limit,
      sortBy: _paginationObject.sortBy,
      order: _paginationObject.order,
      filterText: _paginationObject.filterText,
      branch: initialBranch?.id ?? selectedBranch?.id,
    );

    (await _employeesUseCase.execute(input)).fold(
      (failure) {
        loadingEmployees = false;
        emit(GetEmployeesErrorState());
      },
      (result) {
        if (result.items.length < _paginationObject.limit) {
          _paginationObject = _paginationObject.copyWith(reachedMaxPages: true);
        }

        employees.addAll(result.items);
        loadingEmployees = false;
        emit(GetEmployeesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                             Available Branches                             */
  /* -------------------------------------------------------------------------- */
  bool loadingBranches = false;
  List<Branch> availableBranches = [];
  Branch? selectedBranch;
  getBranches() async {
    if (initialBranch != null) return;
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

  onSelectBranch(Branch? b) {
    selectedBranch = b;
    onRefresh();
    emit(SelectBranchState());
  }

  onCreateEmployee(Employee e) {
    employees.insert(0, e);
    emit(GetEmployeesSuccessState());
  }

  onUpdateEmployee(Employee e) {
    for (int i = 0; i < employees.length; i++) {
      if (e.id == employees[i].id) {
        employees[i].arName = e.arName;
        employees[i].enName = e.enName;
        employees[i].image = e.image;
        employees[i].workingHours = e.workingHours;
        employees[i].email = e.email;
        employees[i].countryCode = e.countryCode;
        employees[i].phoneNumber = e.phoneNumber;
        employees[i].branch = e.branch;
        employees[i].position = e.position;
        employees[i].type = e.type;
        break;
      }
    }
    emit(GetEmployeesSuccessState());
  }

  /* -------------------------------------------------------------------------- */
  /*                           Delete & Toggle Active                           */
  /* -------------------------------------------------------------------------- */
  onDeleteEmployee(BuildContext context, Employee employee) {
    DialogsHelper.showActionConfirm(
      context,
      message: "هل أنت متأكد من حذف هذا الموظف؟",
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _deleteEmployeeUseCase.execute(employee.id)).fold(
          (failure) {
            PopupsManager.dismiss();
            PopupsManager.showExceptionDialog(failure.message);
          },
          (_) {
            PopupsManager.dismiss();
            employees.removeWhere((e) => e.id == employee.id);
            emit(GetEmployeesSuccessState());
          },
        );
      },
    );
  }

  onToggleEmployeeActive(Employee employee, bool isActive) async {
    PopupsManager.showLoadingDialog();
    final input = UpdateEmployeeActiveUseCaseInputs(
      id: employee.id,
      isActive: isActive,
    );
    (await _updateEmployeeActiveUseCase.execute(input)).fold(
      (failure) {
        PopupsManager.dismiss();
        PopupsManager.showExceptionDialog(failure.message);
      },
      (_) {
        PopupsManager.dismiss();
        final index = employees.indexWhere((e) => e.id == employee.id);
        if (index != -1) {
          employees[index].isActive = isActive;
          emit(GetEmployeesSuccessState());
        }
      },
    );
  }
}
