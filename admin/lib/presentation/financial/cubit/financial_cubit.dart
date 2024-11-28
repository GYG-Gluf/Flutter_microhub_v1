import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_preferences.dart';
import 'package:easybook/app/extensions.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/models/backend_models.dart';
import '../../../domain/usecases/backend/employees/top_artists_usecase.dart';
import '../../../domain/usecases/backend/reports/orders_financials_usecase.dart';
import '../../../domain/usecases/backend/reports/orders_report_usecase.dart';
import '../../cubit/app_cubit.dart';
import '../../resources/color_manager.dart';
import '../../resources/strings_manager.dart';
import 'financial_states.dart';

class FinancialCubit extends Cubit<FinancialStates> {
  FinancialCubit(
      this._appCubit, this._artistsUseCase, this._ordersFinancialsUseCase)
      : super(FinancialInitState());
  static FinancialCubit get(context) => BlocProvider.of(context);
  final AppCubit _appCubit;
  final TopArtistsUseCase _artistsUseCase;
  final OrdersFinancialsUseCase _ordersFinancialsUseCase;

  late DateTime fromDate = _appCubit.cachedStartDate != null
      ? _appCubit.cachedStartDate!
      : DateTime.now();

  late DateTime toDate = _appCubit.cachedEndDate != null
      ? _appCubit.cachedEndDate!
      : DateTime.now().add(const Duration(days: 7));

  updateStartDate(DateTime value) {
    fromDate = value;
    onUpdateDate();
  }

  updateEndDate(DateTime value) {
    toDate = value;
    onUpdateDate();
  }

  onUpdateDate() {
    _appCubit.updateCacheFromTo(fromDate, toDate);
    getOrdersFinancialReport(force: true);
    getEmployees();
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Reports                                  */
  /* -------------------------------------------------------------------------- */
  bool loadingReports = false;
  final List<ReportChart> reports = [];
  FinancialOrders? financialOrders;
  int totalCanceled = 0;
  int totalDone = 0;
  int totalWorking = 0;
  int totalPending = 0;
  getOrdersFinancialReport({bool force = false}) async {
    loadingReports = true;
    reports.clear();
    emit(GetReportLoadingState());
    final input = OrdersFinancialsUseCaseInputs(
      fromDate: fromDate.copyWith(hour: 0, minute: 0),
      toDate: toDate.copyWith(hour: 23, minute: 59),
    );

    _ordersFinancialsUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failure) {
              loadingReports = false;
              emit(GetReportErrorState());
            },
            (result) {
              loadingReports = false;
              financialOrders = result;
              final report = result.orderStatusCounts;

              int total = (report?.pending).orZero() +
                  (report?.inQueue).orZero() +
                  (report?.reviewed).orZero() +
                  (report?.working).orZero() +
                  (report?.completed).orZero() +
                  (report?.canceled).orZero();
              if (total == 0) {
                emit(GetReportSuccessState());
                return;
              }

              totalDone = ((((report?.completed).orZero() +
                              (report?.reviewed).orZero()) /
                          total) *
                      100)
                  .round();

              totalCanceled =
                  (((report?.canceled).orZero() / total) * 100).round();

              totalPending =
                  ((((report?.pending).orZero()) / total) * 100).round();

              totalWorking =
                  ((((report?.working).orZero()) / total) * 100).round();

              final pending = 100 - totalDone - totalCanceled - totalPending;

              /* -------------------------------- Completed ------------------------------- */
              reports.add(
                ReportChart(
                  totalDone,
                  AppStrings.completed.tr(),
                  ColorManager.green,
                ),
              );
              /* --------------------------------- Pending -------------------------------- */
              reports.add(
                ReportChart(
                  totalPending,
                  AppStrings.pending.tr(),
                  ColorManager.primary,
                ),
              );
              /* --------------------------------- Cancled -------------------------------- */
              reports.add(
                ReportChart(
                  totalCanceled,
                  AppStrings.canceled.tr(),
                  ColorManager.red,
                ),
              );
              /* ------------------------------- in progress ------------------------------ */
              reports.add(
                ReportChart(
                  totalWorking,
                  AppStrings.inProgress.tr(),
                  ColorManager.blue,
                ),
              );

              emit(GetReportSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Top Artists                                */
  /* -------------------------------------------------------------------------- */
  final List<Employee> topEmployees = [];
  bool loadingEmployees = false;
  getEmployees() async {
    topEmployees.clear();
    loadingEmployees = true;
    emit(GetEmployeesLoadingState());

    final input = TopArtistsUseCaseInputs(
      fromDate: fromDate,
      toDate: toDate,
    );

    (await _artistsUseCase.execute(input)).fold(
      (failure) {
        loadingEmployees = false;
        emit(GetEmployeesErrorState());
      },
      (result) {
        topEmployees.addAll(result);
        loadingEmployees = false;
        emit(GetEmployeesSuccessState());
      },
    );
  }

  onUpdateEmployee(Employee e) {
    for (int i = 0; i < topEmployees.length; i++) {
      if (e.id == topEmployees[i].id) {
        topEmployees[i].arName = e.arName;
        topEmployees[i].enName = e.enName;
        topEmployees[i].image = e.image;
        topEmployees[i].workingHours = e.workingHours;
        topEmployees[i].email = e.email;
        topEmployees[i].countryCode = e.countryCode;
        topEmployees[i].phoneNumber = e.phoneNumber;
        topEmployees[i].branch = e.branch;
        topEmployees[i].position = e.position;
        topEmployees[i].type = e.type;
        break;
      }
    }
    emit(GetEmployeesSuccessState());
  }
}
