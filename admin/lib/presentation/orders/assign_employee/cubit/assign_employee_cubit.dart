import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/app_enums.dart';
import '../../../../app/constants.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/employees/get_employee_usecase.dart';
import '../../../common/freezed/freezed.dart';
import 'assign_employee_states.dart';

class AssignEmployeeCubit extends Cubit<AssignEmployeeStates> {
  AssignEmployeeCubit(
    this.title,
    this.role,
    this.branchId,
    this.onSelection,
    this.blockedEmployees,
    this.initialSelectionId,
    this._employeesUseCase,
  ) : super(EmployeesInitState());
  static AssignEmployeeCubit get(context) => BlocProvider.of(context);
  final String? branchId;
  final String? initialSelectionId;
  final String title;
  final UserRole? role;
  final Function(Employee) onSelection;
  final EmployeesUseCase _employeesUseCase;
  final List<Employee> employees = [];
  final List<String>? blockedEmployees;
  Employee? selectedEmployee;

  selectEmployee(Employee e) {
    selectedEmployee = e;
    emit(SelectEmployeeState());
  }

  PaginationObject _paginationObject = PaginationObject(
    100,
    1,
    false,
    Constants.empty,
    SortType.DESC,
    null,
    null,
    null,
    null,
  );

  /* -------------------------------------------------------------------------- */
  /*                                Get Employees                               */
  /* -------------------------------------------------------------------------- */
  bool loadingEmployees = false;
  getEmployees({bool force = false}) async {
    if (_paginationObject.reachedMaxPages && !force) return;
    loadingEmployees = true;
    emit(GetEmployeesLoadingState());

    final input = EmployeesUseCaseInputs(
      page: _paginationObject.currentPage,
      limit: _paginationObject.limit,
      sortBy: _paginationObject.sortBy,
      filterText: _paginationObject.employeeName,
      order: _paginationObject.order,
      branch: branchId,
      role: role,
    );

    (await _employeesUseCase.execute(input)).fold(
      (failure) {
        loadingEmployees = false;
        emit(GetEmployeesErrorState());
      },
      (result) {
        employees.clear();
        if (result.totalPages <= _paginationObject.currentPage) {
          _paginationObject = _paginationObject.copyWith(reachedMaxPages: true);
        }
        _paginationObject = _paginationObject.copyWith(
          currentPage: result.currentPage,
        );
        employees.addAll(result.items.where((e) =>
            // e.role == UserRole.ARTIST.name &&
            !(blockedEmployees?.contains(e.id) ?? false)));

        if (initialSelectionId != null) {
          for (var e in employees) {
            if (e.id == initialSelectionId) {
              selectEmployee(e);
              break;
            }
          }
        }
        loadingEmployees = false;
        emit(GetEmployeesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                             Available Branches                             */
  /* -------------------------------------------------------------------------- */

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
}
