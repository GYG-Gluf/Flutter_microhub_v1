import 'package:calendar_view/calendar_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/app_enums.dart';
import '../../../../app/constants.dart';
import '../../../../app/di.dart';
import '../../../../data/local/system_lookup.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/branches/branch_time_frames_usecase.dart';
import '../../../../domain/usecases/backend/employees/get_employee_usecase.dart';
import '../../../../domain/usecases/backend/orders/orders_usecase.dart';
import '../../../../domain/usecases/backend/reports/orders_report_usecase.dart';
import '../../../../domain/usecases/backend/reservations/reservations_usecase.dart';
import '../../../domain/usecases/backend/orders/order_details_usecase.dart';
import '../../../domain/usecases/backend/reports/branch_count_usecase.dart';
import '../../../domain/usecases/backend/reports/customer_count_usecase.dart';
import '../../../domain/usecases/backend/reports/employee_count_usecase.dart';
import '../../../domain/usecases/backend/reports/home_analysis_usecase.dart';
import '../../../domain/usecases/backend/reports/service_count_usecase.dart';
import '../../../domain/usecases/backend/reports/top_reservations_usecase.dart';
import '../../common/freezed/freezed.dart';
import '../../resources/color_manager.dart';
import '../../resources/popups_manager.dart';
import 'analysis_states.dart';

class AnalysisHomeCubit extends Cubit<AnalysisHomeStates> {
  AnalysisHomeCubit(
    this._appCubit,
    this._ordersReportUseCase,
    this._topReservationsUseCase,
    this._homeAnalysisUseCase,
    this._orderDetailsUseCase,
  ) : super(AnalysisHomeInitState());
  static AnalysisHomeCubit get(context) => BlocProvider.of(context);
  final AppCubit _appCubit;
  final OrdersReportUseCase _ordersReportUseCase;
  final TopReservationsUseCase _topReservationsUseCase;
  final HomeAnalysisUseCase _homeAnalysisUseCase;
  final OrderDetailsUseCase _orderDetailsUseCase;

  WeekTimeFrameObject timeFrames = WeekTimeFrameObject(
    instance<SystemLookUp>().days.firstWhere(
          (day) => day.id == DateTime.now().localWeekDay,
        ),
    [],
  );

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
    getCounts(force: true);
    getReport(force: true);
    getTopReserations(force: true);
    getComingOrders(force: true);
  }

  refresh() {
    emit(AnalysisHomeInitState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                Call Use Case                               */
  /* -------------------------------------------------------------------------- */

  final PaginationObject _paginationObject = PaginationObject(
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

  bool loadingOrders = false;
  ReservationOrder? comingOrder;
  List<ReservationOrder> orders = [];
  getComingOrders({bool force = false}) async {
    if (Constants.role == UserRole.ACCOUNTANT) return;
    if (!force && _appCubit.cachedOrders.isNotEmpty) {
      orders.clear();
      orders.addAll(_appCubit.cachedOrders);
      return;
    }
    // if (loadingOrders) return;
    orders.clear();
    loadingOrders = true;
    emit(GetOrdersLoadingState());

    final input = OrdersUseCaseInputs(
      page: 1,
      limit: _paginationObject.limit,
      fromDate: fromDate,
      toDate: toDate,
      orderStatus: OrderStatus.InQueue.serverName,
      // branchId: branch.id,
      // date: currentDate,
    );

    (await instance<OrdersUseCase>().execute(input)).fold(
      (failure) {
        loadingOrders = false;
        emit(GetOrdersErrorState());
      },
      (result) {
        // if (result.items.isNotEmpty) {
        //   comingOrder = result.items.first;
        // }

        orders.addAll(result.items);
        _appCubit.updateCachedOrders(orders);

        loadingOrders = false;
        emit(GetOrdersSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                              Top Reservations                              */
  /* -------------------------------------------------------------------------- */
  bool loadingTopReserations = false;
  final List<TopReservation> topReserations = [];
  getTopReserations({bool force = false}) async {
    if (!force && _appCubit.cachedTopReserations.isNotEmpty) {
      topReserations.clear();
      topReserations.addAll(_appCubit.cachedTopReserations);
      return;
    }
    loadingTopReserations = true;
    topReserations.clear();
    emit(GetOrdersLoadingState());

    final input = TopReservationsUseCaseInputs(
      fromDate: fromDate,
      toDate: toDate,
    );

    (await _topReservationsUseCase.execute(input)).fold(
      (failure) {
        loadingTopReserations = false;
        emit(GetOrdersErrorState());
      },
      (result) {
        topReserations.clear();
        topReserations.addAll(result);
        loadingTopReserations = false;
        _appCubit.updateCachedReservations(topReserations);
        emit(GetOrdersSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Reports                                  */
  /* -------------------------------------------------------------------------- */
  bool loadingReports = false;
  final List<ReportChart> reports = [];
  getReport({bool force = false}) async {
    if (!force && _appCubit.cachedAnalysisReport.isNotEmpty) {
      reports.clear();
      reports.addAll(_appCubit.cachedAnalysisReport);
      return;
    }

    loadingReports = true;
    reports.clear();
    emit(GetReportLoadingState());
    final input = OrdersReportUseCaseInputs(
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

              // if (total == 0) {
              //   emit(GetReportSuccessState());
              //   return;
              // }

              final done = total == 0
                  ? 0
                  : (((result.completed + result.reviewed) / total) * 100)
                      .round();
              final canceled =
                  total == 0 ? 0 : (((result.canceled / total) * 100).round());
              final inProgress =
                  total == 0 ? 0 : ((((result.working) / total) * 100).round());
              final pending =
                  total == 0 ? 0 : (100 - done - canceled - inProgress);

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

              _appCubit.updateCachedAnalysisReport(reports);

              emit(GetReportSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Get Counts                                 */
  /* -------------------------------------------------------------------------- */
  HomeAnalysis? homeAnalysis;
  bool loadingAnalysis = false;
  getCounts({bool force = false}) async {
    if (!force && _appCubit.cachedHomeAnalysis != null) {
      homeAnalysis = _appCubit.cachedHomeAnalysis;
      return;
    }
    loadingAnalysis = true;
    emit(GetCountsLoadingState());
    _homeAnalysisUseCase.execute(null).then(
          (usecase) => usecase.fold(
            (failure) {
              loadingAnalysis = false;
              emit(GetCountsErrorState());
            },
            (report) {
              homeAnalysis = report;
              loadingAnalysis = false;
              if (homeAnalysis != null) {
                _appCubit.updateCachedHomeAnalysis(homeAnalysis!);
              }
              emit(GetCountsSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                             Open Order Details                             */
  /* -------------------------------------------------------------------------- */
  openOrderDetails(BuildContext context, String orderId) {
    PopupsManager.showLoadingDialog();
    _orderDetailsUseCase.execute(orderId).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (order) {
              PopupsManager.dismiss();
              context.push(Routes.orderDetails, extra: order);
            },
          ),
        );
  }
}
