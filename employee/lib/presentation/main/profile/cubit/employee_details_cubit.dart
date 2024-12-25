import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/usecases/backend/employees/artist_comments_usecase.dart';
import '../../../../domain/usecases/backend/employees/get_profile_usecase.dart';
import '../../../../domain/usecases/backend/employees/my_reviews_usecase.dart';
import '../../../../domain/usecases/backend/reports/artist_report_usecase.dart';
import '../../../../domain/usecases/backend/reports/employee_orders_report_usecase.dart';
import '../../../../domain/usecases/backend/reports/orders_report_usecase.dart';
import '../../../common/freezed/freezed.dart';
import '../../../resources/color_manager.dart';
import '../../../resources/strings_manager.dart';
import 'employee_details_states.dart';

class MyProfileCubit extends Cubit<MyProfileStates> {
  MyProfileCubit(
    this._myProfile,
    this._ordersReportUseCase,
    this._myReviewsUseCase,
    this._artistReportUseCase,
  ) : super(MyProfileInitState());

  final OrdersReportUseCase _ordersReportUseCase;
  final ArtistReportUseCase _artistReportUseCase;
  static MyProfileCubit get(context) => BlocProvider.of(context);
  final EmployeeProfileUseCase _myProfile;
  final ArtistCommentsUseCase _myReviewsUseCase;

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
    getEmployeeReport();
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Reviews                                  */
  /* -------------------------------------------------------------------------- */
  PaginationObject _paginationObject = PaginationObject(
    6,
    0,
    false,
    Constants.empty,
    SortType.DESC,
    null,
    null,
    null,
    null,
  );

  bool loadingReviews = false;
  final List<OrderComment> reviews = [];
  getReviews() async {
    if (employee == null ||
        Constants.role != UserRole.ARTIST ||
        _paginationObject.reachedMaxPages) {
      return;
    }
    reports.clear();
    loadingReviews = true;
    emit(ReviewsLoadingState());

    _paginationObject = _paginationObject.copyWith(
        currentPage: _paginationObject.currentPage + 1);
    final input = ArtistCommentsUseCaseInputs(
      id: employee!.id,
      page: _paginationObject.currentPage,
      limit: _paginationObject.limit,
      sortBy: _paginationObject.sortBy,
      // order: _paginationObject.order,
      // fromDate: fromDate,
      // toDate: toDate,
    );
    /* ----------------------------- -Call Use Case ----------------------------- */

    (await _myReviewsUseCase.execute(input)).fold(
      (failure) {
        loadingReviews = false;
        emit(ReviewsErrorState());
      },
      (result) {
        if (result.items.length < _paginationObject.limit) {
          _paginationObject = _paginationObject.copyWith(reachedMaxPages: true);
        }

        reviews.addAll(result.items);
        loadingReviews = false;
        emit(ReviewsSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Reports                                  */
  /* -------------------------------------------------------------------------- */
  bool loadingReports = false;
  final List<ReportChart> reports = [];

  getEmployeeReport() {
    if (Constants.role == UserRole.COORDINATOR) return;
    reports.clear();
    loadingReports = true;
    emit(GetReportLoadingState());
    final input = OrdersReportUseCaseInputs(
      employeeId: Constants.role == UserRole.ARTIST ? null : employee?.id,
      fromDate: fromDate,
      toDate: toDate,
    );

    (Constants.role == UserRole.ARTIST
            ? _artistReportUseCase
            : _ordersReportUseCase)
        .execute(input)
        .then(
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
              totalOrders = total;
              if (total == 0) {
                emit(GetReportSuccessState());
                return;
              }
              final done =
                  (((result.completed + result.reviewed) / total) * 100)
                      .round();
              final canceled = ((result.canceled / total) * 100).round();
              final inProgress = (((result.working) / total) * 100).round();
              final pending = 100 - done - canceled - inProgress;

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
              if (Constants.role != UserRole.ARTIST) {
                reports.add(
                  ReportChart(
                    canceled,
                    AppStrings.canceled.tr(),
                    ColorManager.red,
                  ),
                );
              }
              /* ------------------------------- in progress ------------------------------ */
              reports.add(
                ReportChart(
                  inProgress,
                  AppStrings.inProgress.tr(),
                  ColorManager.blue,
                ),
              );

              emit(GetReportSuccessState());
            },
          ),
        );
  }

  // /* -------------------------------------------------------------------------- */
  // /*                                Orders Cound                                */
  // /* -------------------------------------------------------------------------- */
  int totalOrders = 0;
  // getOrdersFinancialReport({bool force = false}) async {
  //   loadingReports = true;
  //   emit(GetReportLoadingState());
  //   final input = EmployeeOrderReportUseCaseInputs(
  //     employeeId: employee.id,
  //     fromDate: fromDate.copyWith(hour: 0),
  //     toDate: toDate.copyWith(hour: 23, minute: 59),
  //   );

  //   _employeeOrderReportUseCase.execute(input).then(
  //         (usecase) => usecase.fold(
  //           (failure) {
  //             loadingReports = false;
  //             emit(GetReportErrorState());
  //           },
  //           (result) {
  //             totalOrders = 0;
  //             for (var item in result) {
  //               totalOrders += int.tryParse(item.orderCount) ?? 0;
  //             }
  //             loadingReports = false;

  //             emit(GetReportSuccessState());
  //           },
  //         ),
  //       );
  // }

  /* -------------------------------------------------------------------------- */
  /*                                 Get Profile                                */
  /* -------------------------------------------------------------------------- */
  Employee? employee;
  bool loadingProfile = false;
  getProfie() {
    if (Constants.token.isEmpty) return;
    loadingProfile = true;
    emit(ProfileLoadingState());
    _myProfile.execute(null).then(
          (usecase) => usecase.fold(
            (failure) {
              loadingProfile = false;
              emit(ProfileErrorState());
            },
            (profile) {
              employee = profile;
              getEmployeeReport();
              loadingProfile = false;
              _paginationObject = _paginationObject.copyWith(
                currentPage: 0,
                reachedMaxPages: false,
              );
              getReviews();
              emit(ProfileSuccessState());
            },
          ),
        );
  }
}
