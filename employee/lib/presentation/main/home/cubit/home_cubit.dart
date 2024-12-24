import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/usecases/backend/customers/get_cutomer_usecase.dart';
import 'package:easybook/presentation/common/freezed/freezed.dart';
import 'package:easybook/presentation/main/home/view/home_view.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_bar_code_scanner_dialog/qr_bar_code_scanner_dialog.dart';

import '../../../../app/app_enums.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/branches/branches_usecase.dart';
import '../../../../domain/usecases/backend/employees/get_profile_usecase.dart';
import '../../../../domain/usecases/backend/employees/top_artists_usecase.dart';
import '../../../../domain/usecases/backend/orders/artist_orders_usecase.dart';
import '../../../../domain/usecases/backend/orders/order_details_usecase.dart';
import '../../../../domain/usecases/backend/orders/orders_usecase.dart';
import '../../../../domain/usecases/backend/reports/orders_financials_usecase.dart';
import '../../../resources/popups_manager.dart';
import '../../../resources/strings_manager.dart';
import 'home_states.dart';

class ArtistHomeCubit extends Cubit<ArtistHomeStates> {
  ArtistHomeCubit(this._artistOrdersUseCase, this._ordersUseCase,
      this._ordersFinancialsUseCase, this._artistsUseCase)
      : super(ArtistHomeInitState());
  static ArtistHomeCubit get(context) => BlocProvider.of(context);
  DateTime currentDate = DateTime.now();
  final ArtistOrdersUseCase _artistOrdersUseCase;
  final OrdersFinancialsUseCase _ordersFinancialsUseCase;
  final OrdersUseCase _ordersUseCase;

  final TopArtistsUseCase _artistsUseCase;
  updateDate(DateTime value) {
    currentDate = value;
    getComingOrder();
    getPendingOrder();
    getEmployees();
  }

  /* -------------------------------------------------------------------------- */
  /*                               Can Add Branch                               */
  /* -------------------------------------------------------------------------- */
  bool get accessAllOrders => (Constants.role == UserRole.SUPERADMIN ||
      Constants.role == UserRole.ADMIN ||
      Constants.role == UserRole.RECEPTIONIST ||
      Constants.role == UserRole.ARTISTMANAGER ||
      Constants.role == UserRole.COORDINATOR);

  bool get enableDrawer => (Constants.role == UserRole.RECEPTIONIST);

  /* -------------------------------------------------------------------------- */
  /*                               Pending Orders                               */
  /* -------------------------------------------------------------------------- */
  bool loadingPendingOrders = false;
  final List<ReservationOrder> pendingOrders = [];

  getPendingOrder() async {
    if (loadingPendingOrders || Constants.role == UserRole.ARTIST) return;

    loadingPendingOrders = true;
    pendingOrders.clear();
    emit(GetOrdersLoadingState());

    final input = OrdersUseCaseInputs(
      orderStatus: OrderStatus.Pending.serverName,
      page: 1,
      limit: 100,
      fromDate: currentDate.copyWith(hour: 0, minute: 0),
      toDate:
          currentDate.add(const Duration(days: 1)).copyWith(hour: 0, minute: 0),
    );

    (await _ordersUseCase.execute(input)).fold(
      (failure) {
        loadingPendingOrders = false;
        emit(GetOrdersErrorState());
      },
      (result) {
        pendingOrders.addAll(result.items);
        pendingOrders.sort((a, b) =>
            a.reservation!.startTime.compareTo(b.reservation!.startTime));
        loadingPendingOrders = false;
        emit(GetOrdersSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Call Use Case                               */
  /* -------------------------------------------------------------------------- */
  bool loadingOrders = false;
  final List<ReservationOrder> comingOrders = [];

  getComingOrder() async {
    if (loadingOrders) return;

    loadingOrders = true;
    comingOrders.clear();
    emit(GetOrdersLoadingState());

    final input = OrdersUseCaseInputs(
      orderStatus:
          "${OrderStatus.InQueue.serverName},${OrderStatus.Working.serverName}",
      page: 1,
      limit: 100,
      fromDate: currentDate.copyWith(hour: 0, minute: 0),
      toDate:
          currentDate.add(const Duration(days: 1)).copyWith(hour: 0, minute: 0),
    );

    final input2 = ArtistOrdersUseCaseInputs(
      orderStatus:
          "${OrderStatus.InQueue.serverName},${OrderStatus.Working.serverName}",
      page: 1,
      limit: 4,
      date: currentDate,
    );

    (await (accessAllOrders
            ? _ordersUseCase.execute(input)
            : _artistOrdersUseCase.execute(input2)))
        .fold(
      (failure) {
        loadingOrders = false;
        emit(GetOrdersErrorState());
      },
      (result) {
        comingOrders.addAll(result.items);
        comingOrders.sort((a, b) =>
            a.reservation!.startTime.compareTo(b.reservation!.startTime));
        loadingOrders = false;
        emit(GetOrdersSuccessState());
      },
    );
  }

  onAddReservation(ReservationOrder r) {
    comingOrders.add(r);
    comingOrders.sort(
        (a, b) => a.reservation!.startTime.compareTo(b.reservation!.startTime));
    emit(GetOrdersSuccessState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Reports                                  */
  /* -------------------------------------------------------------------------- */
  bool loadingReports = false;
  final List<ReportChart> reports = [];
  FinancialOrders? financialOrders;
  int totalCanceled = 0;
  int totalWorking = 0;
  int totalDone = 0;
  int totalPending = 0;
  getOrdersFinancialReport() async {
    loadingReports = true;
    reports.clear();
    emit(GetReportLoadingState());
    final input = OrdersFinancialsUseCaseInputs(

        // fromDate: fromDate.copyWith(hour: 0),
        // toDate: toDate.copyWith(hour: 23, minute: 59),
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

              totalWorking =
                  ((((report?.working).orZero()) / total) * 100).round();

              final totalPending =
                  100 - totalDone - totalCanceled - totalWorking;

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
      fromDate: currentDate,
      toDate: currentDate,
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

  /* -------------------------------------------------------------------------- */
  /*                                Scan Order Qr                               */
  /* -------------------------------------------------------------------------- */
  final _qrBarCodeScannerDialogPlugin = QrBarCodeScannerDialog();
  openOrderWithQr(BuildContext context) {
    _qrBarCodeScannerDialogPlugin.getScannedQrBarCode(
      context: context,
      onCode: (orderId) {
        if (orderId != null) {
          openOrderDetails(context, orderId);
        }
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                             Open Order Details                             */
  /* -------------------------------------------------------------------------- */
  openOrderDetails(BuildContext context, String orderId) {
    FocusManager.instance.primaryFocus?.unfocus();
    PopupsManager.showLoadingDialog();
    instance<OrderDetailsUseCase>().execute(orderId).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (order) {
              PopupsManager.dismiss();
              context.push(Routes.orderDetails, extra: order);
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                               Serahc Customer                              */
  /* -------------------------------------------------------------------------- */
  final searchController = TextEditingController();
  getCustomer(BuildContext contedxt) async {
    FocusManager.instance.primaryFocus?.unfocus();

    PopupsManager.showLoadingDialog();
    instance<GetCustomerUseCase>().execute(searchController.text.trim()).then(
          (usecase) => usecase.fold(
            (failure) {
              PopupsManager.showExceptionDialog(
                  AppStrings.customerNotFound.tr());
            },
            (resut) {
              PopupsManager.dismiss();
              contedxt.push(Routes.customerDetails, extra: resut);
            },
          ),
        );
  }

  onClientPhoneChanged(BuildContext context, String value) {
    if (value.length == 9) {
      getCustomer(context);
    }
  }

  // /* -------------------------------------------------------------------------- */
  // /*                                   Reports                                  */
  // /* -------------------------------------------------------------------------- */
  // List<ReportChart> get reports => [
  //       ReportChart(
  //         55,
  //         "Completed",
  //         ColorManager.green,
  //       ),
  //       ReportChart(
  //         37,
  //         "Pending",
  //         ColorManager.primary,
  //       ),
  //       ReportChart(
  //         22,
  //         "Canceled",
  //         ColorManager.red,
  //       ),
  //       ReportChart(
  //         13,
  //         "Changed",
  //         ColorManager.blue,
  //       ),
  //     ];
}
