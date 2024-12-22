import 'package:calendar_view/calendar_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/app_enums.dart';
import '../../../../app/constants.dart';
import '../../../../app/di.dart';
import '../../../../data/local/system_lookup.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/branches/branch_time_frames_usecase.dart';
import '../../../../domain/usecases/backend/employees/get_employee_usecase.dart';
import '../../../../domain/usecases/backend/employees/top_artists_usecase.dart';
import '../../../../domain/usecases/backend/employees/update_employee_usecase.dart';
import '../../../../domain/usecases/backend/orders/orders_usecase.dart';
import '../../../../domain/usecases/backend/reports/branches_report_usecase.dart';
import '../../../../domain/usecases/backend/reports/orders_report_usecase.dart';
import '../../../../domain/usecases/backend/reservations/reservations_usecase.dart';
import '../../../common/freezed/freezed.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/popups_manager.dart';
import 'branch_details_states.dart';

class BranchDetailsCubit extends Cubit<BranchDetailsStates> {
  BranchDetailsCubit(
    this.branch,
    this._ordersReportUseCase,
    this._employeesUseCase,
    this._reservationsUseCase,
    this._branchesReportUseCase,
    this._updateEmployeeUseCase,
  ) : super(BranchDetailsInitState());
  static BranchDetailsCubit get(context) => BlocProvider.of(context);
  final Branch branch;
  final EmployeesUseCase _employeesUseCase;
  final OrdersUseCase _reservationsUseCase;
  final OrdersReportUseCase _ordersReportUseCase;
  final BranchesReportUseCase _branchesReportUseCase;
  final UpdateEmployeeUseCase _updateEmployeeUseCase;
  WeekTimeFrameObject timeFrames = WeekTimeFrameObject(
    instance<SystemLookUp>().days.firstWhere(
          (day) => day.id == DateTime.now().localWeekDay,
        ),
    [],
  );

  DateTime fromDate = DateTime.now();
  DateTime toDate = DateTime.now().add(const Duration(days: 7));
  updateStartDate(DateTime value) {
    fromDate = value;
    onUpdateDate();
  }

  updateEndDate(DateTime value) {
    toDate = value;
    onUpdateDate();
  }

  onUpdateDate() {
    getBranchReport();
    getReport();
    getComingOrders();
  }

  /* -------------------------------------------------------------------------- */
  /*                                Call Use Case                               */
  /* -------------------------------------------------------------------------- */
  bool loadingOrders = true;
  ReservationOrder? comingOrder;
  List<ReservationOrder> orders = [];
  getComingOrders() async {
    // if (Constants.role == UserRole.ACCOUNTANT) return;
    loadingOrders = true;
    orders.clear();
    emit(GetOrdersLoadingState());

    final input = OrdersUseCaseInputs(
      page: 1,
      limit: _paginationObject.limit,
      branchId: branch.id,
      fromDate: fromDate,
      toDate: toDate,
      orderStatus: Constants.role == UserRole.ARTISTMANAGER
          ? "${OrderStatus.Completed.serverName},${OrderStatus.Reviewed.serverName}"
          : null,
      // date: currentDate,
    );
    (await _reservationsUseCase.execute(input)).fold(
      (failure) {
        loadingOrders = false;
        emit(GetOrdersErrorState());
      },
      (result) {
        if (result.items.isNotEmpty) {
          comingOrder = result.items.first;
        }
        orders.addAll(result.items);

        loadingOrders = false;
        emit(GetOrdersSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Reports                                  */
  /* -------------------------------------------------------------------------- */
  bool loadingReports = false;
  final List<ReportChart> reports = [];
  getBranchReport() {
    if (Constants.role == UserRole.COORDINATOR) return;
    loadingReports = true;
    emit(GetReportLoadingState());
    final input = OrdersReportUseCaseInputs(
      branchId: branch.id,
      fromDate: fromDate,
      toDate: toDate,
    );

    _ordersReportUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failure) {
              loadingReports = false;
              emit(GetReportErrorState());
            },
            (result) {
              loadingReports = false;
              int total = result.pending +
                  result.inQueue +
                  result.reviewed +
                  result.working +
                  result.completed +
                  result.canceled;
              if (total == 0) {
                emit(GetReportSuccessState());
                return;
              }

              final done = ((((Constants.role == UserRole.ARTISTMANAGER
                                  ? 0
                                  : result.completed) +
                              result.reviewed) /
                          total) *
                      100)
                  .round();

              final canceled = Constants.role == UserRole.ARTISTMANAGER
                  ? 0
                  : ((result.canceled / total) * 100).round();
              final inProgress = Constants.role == UserRole.ARTISTMANAGER
                  ? 0
                  : (((result.working) / total) * 100).round();
              final pending = 100 - done - canceled - inProgress;
              reports.clear();

              /* -------------------------------- Completed ------------------------------- */
              reports.add(
                ReportChart(
                  done,
                  AppStrings.completed.tr(),
                  ColorManager.green,
                ),
              );
              /* --------------------------------- Pending -------------------------------- */
              reports.add(
                ReportChart(
                  pending,
                  AppStrings.pending.tr(),
                  ColorManager.primary,
                ),
              );
              /* --------------------------------- Cancled -------------------------------- */
              if (Constants.role != UserRole.ARTISTMANAGER) {
                reports.add(
                  ReportChart(
                    canceled,
                    AppStrings.canceled.tr(),
                    ColorManager.red,
                  ),
                );
                /* ------------------------------- in progress ------------------------------ */
                reports.add(
                  ReportChart(
                    inProgress,
                    AppStrings.inProgress.tr(),
                    ColorManager.blue,
                  ),
                );
              }

              emit(GetReportSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Get Employees                               */
  /* -------------------------------------------------------------------------- */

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
  bool loadingEmployees = false;
  final List<Employee> employees = [];
  getEmployees({bool force = false}) async {
    if (canSeeEmployees) {
      if (_paginationObject.reachedMaxPages && !force) return;
      loadingEmployees = true;
      emit(GetEmployeesLoadingState());

      final input = EmployeesUseCaseInputs(
        page: _paginationObject.currentPage,
        limit: 10,
        sortBy: _paginationObject.sortBy,
        filterText: _paginationObject.employeeName,
        order: _paginationObject.order,
        branch: branch.id,
        role: Constants.role == UserRole.ARTISTMANAGER ? UserRole.ARTIST : null,
      );

      (await _employeesUseCase.execute(input)).fold(
        (failure) {
          loadingEmployees = false;
          emit(GetEmployeesErrorState());
        },
        (result) {
          employees.clear();
          if (result.totalPages <= _paginationObject.currentPage) {
            _paginationObject =
                _paginationObject.copyWith(reachedMaxPages: true);
          }
          _paginationObject = _paginationObject.copyWith(
            currentPage: result.currentPage,
          );
          employees.addAll(result.items);
          loadingEmployees = false;
          emit(GetEmployeesSuccessState());
        },
      );
    }
  }

  bool get canSeeEmployees => (Constants.role == UserRole.ADMIN ||
      Constants.role == UserRole.SUPERADMIN ||
      Constants.role == UserRole.ACCOUNTANT ||
      Constants.role == UserRole.ARTISTMANAGER ||
      Constants.role == UserRole.RECEPTIONIST);

  /* -------------------------------------------------------------------------- */
  /*                             On Update Employee                             */
  /* -------------------------------------------------------------------------- */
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

  onCreateEmployee(Employee e) {
    if (e.branch?.id == branch.id) {
      employees.add(e);
    }
    emit(GetEmployeesSuccessState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Get Report                                 */
  /* -------------------------------------------------------------------------- */
  bool loadingRepoort = false;
  double totalDeposit = 0;
  double totalRemaining = 0;
  getReport() {
    loadingRepoort = true;
    emit(GetReportLoadingState());
    _branchesReportUseCase
        .execute(
          BranchesReportUseCaseInputs(
            branchId: branch.id,
            fromDate: fromDate,
            toDate: toDate.copyWith(hour: 24, minute: 59),
          ),
        )
        .then(
          (usecase) => usecase.fold(
            (failure) {
              loadingRepoort = false;
              emit(GetReportErrorState());
            },
            (report) {
              loadingRepoort = false;
              totalDeposit = 0;
              totalRemaining = 0;
              for (var item in report) {
                totalDeposit += item.totalDeposits;
                totalRemaining += item.totalRemaining;
              }
              emit(GetReportSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                               On Create Type                               */
  /* -------------------------------------------------------------------------- */
  updateEmployee(Employee employee) async {
    if (employee.branch?.id == branch.id) return;
    FocusManager.instance.primaryFocus?.unfocus();
    PopupsManager.showLoadingDialog();
    /* ---------------------------------- Input --------------------------------- */
    final input = UpdateEmployeeUseCaseInputs(
      id: employee.id,
      arabicName: employee.arName,
      englishName: employee.enName,
      branch: branch.id,
      position: employee.position!.id,
      employeeType: employee.type!.id,
      email: employee.email,
      workingHours: int.parse(employee.workingHours),
      countryCode: employee.countryCode,
      phoneNumber: employee.phoneNumber,
      password: "null",
      image: null,
    );
    /* ------------------------------ Call Use Case ----------------------------- */
    (await _updateEmployeeUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (result) {
        PopupsManager.showSuccessDialog(AppStrings.updatedSuccessfully.tr());
        employee.branch = branch;
        employees.insert(0, employee);
        emit(GetEmployeesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Top Artists                                */
  /* -------------------------------------------------------------------------- */
  final List<Employee> topEmployees = [];
  bool loadingTopEmployees = false;
  getTopEmployees() async {
    topEmployees.clear();
    loadingTopEmployees = true;
    emit(GetEmployeesLoadingState());

    final input = TopArtistsUseCaseInputs(
      fromDate: fromDate,
      toDate: toDate,
      branch: branch.id,
    );

    (await instance<TopArtistsUseCase>().execute(input)).fold(
      (failure) {
        loadingTopEmployees = false;
        emit(GetEmployeesErrorState());
      },
      (result) {
        topEmployees.addAll(result);
        loadingTopEmployees = false;
        emit(GetEmployeesSuccessState());
      },
    );
  }
}
