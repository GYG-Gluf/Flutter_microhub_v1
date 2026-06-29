import 'dart:async';

import 'package:easybook/app/constants.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/usecases/backend/branches/branch_calendar_usecase.dart';
import 'package:easybook/presentation/cubit/app_cubit.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:syncfusion_flutter_calendar/calendar.dart';

import '../../../../app/app_enums.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/branches/branches_usecase.dart';
import '../../../../domain/usecases/backend/orders/order_details_usecase.dart';
import '../../../resources/color_manager.dart';
import 'branch_calendar_states.dart';

class BranchCalendarCubit extends Cubit<BranchCalendarStates> {
  BranchCalendarCubit(
    this.initialBranch,
    this._appCubit,
    this._calendarUseCase,
    this._orderDetailsUseCase,
    this._branchesUseCase,
  ) : super(BranchCalendarInitState());

  static BranchCalendarCubit get(context) => BlocProvider.of(context);
  final Branch? initialBranch;
  final AppCubit _appCubit;
  final BranchesCalendarUseCase _calendarUseCase;
  final OrderDetailsUseCase _orderDetailsUseCase;
  final BranchesUseCase _branchesUseCase;

  final CalendarController syncfusionController = CalendarController();

  // 600ms debounce prevents burst API calls when user swipes quickly
  Timer? _viewChangedDebounce;

  List<Appointment> appointmentsList = [];

  /* -------------------------------------------------------------------------- */
  /* Change Selected Branch                           */
  /* -------------------------------------------------------------------------- */
  Branch? branch;
  changeBranch(BuildContext context, Branch b) {
    branch = b;
    emit(ChangeBranchState());
    initCalendar(context);
  }

  bool loadingBranches = false;
  final List<Branch> availableBranches = [];
  getBranches(BuildContext context) async {
    if (_appCubit.cachedBranchs.isNotEmpty) {
      availableBranches.addAll(_appCubit.cachedBranchs);
      changeBranch(context, availableBranches.first);
      return;
    }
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
        _appCubit.updateCachedBranchs(result.items);
        availableBranches.addAll(result.items);
        if (availableBranches.isNotEmpty) {
          changeBranch(context, availableBranches.first);
        }
        loadingBranches = false;
        emit(GetBranchesSuccessState());
      },
    );
  }

  //      ┌──────────────────────────────────────────────────────────┐
  //                          Change Calendar type
  //      └──────────────────────────────────────────────────────────┘
  FilterPeriod periodFilter = FilterPeriod.monthly;

  CalendarView getSyncfusionView(FilterPeriod period) {
    switch (period) {
      case FilterPeriod.daily:
        return CalendarView.day;
      case FilterPeriod.weekly:
        return CalendarView.week;
      case FilterPeriod.monthly:
        return CalendarView.month;
    }
  }

  changePeriodFilter(BuildContext context, FilterPeriod value,
      {bool updateCalendar = true}) {
    periodFilter = value;
    syncfusionController.view = getSyncfusionView(value);
    emit(ChangeCalendarTimeState());
    if (updateCalendar) {
      initCalendar(context);
    }
  }

  //      ┌──────────────────────────────────────────────────────────┐
  //                           Change Start Date
  //      └──────────────────────────────────────────────────────────┘
  DateTime previousDate = DateTime.now().copyWith(day: 1);
  DateTime currentDate = DateTime.now().copyWith(day: 1);
  onChangeDate(BuildContext context, DateTime date,
      {bool updateCalendar = true}) {
    currentDate = date;
    syncfusionController.displayDate = date;
    emit(ChangeCalendarTimeState());
    if (updateCalendar) {
      initCalendar(context);
    }
  }

  //      ┌──────────────────────────────────────────────────────────┐
  //                           Calculate To Date
  //      └──────────────────────────────────────────────────────────┘
  (DateTime, DateTime) get dateFilter {
    return switch (periodFilter) {
      FilterPeriod.daily => (
          currentDate.copyWith(hour: 0, minute: 0),
          currentDate.copyWith(hour: 23, minute: 59, second: 59)
        ),
      FilterPeriod.weekly => currentDate.firstAndLastDayOfWeek,
      FilterPeriod.monthly => currentDate.firstAndLastMonthDay,
    };
  }

  //      ┌──────────────────────────────────────────────────────────┐
  //                      Period Navigation Methods
  //      └──────────────────────────────────────────────────────────┘
  goToPreviousPeriod(BuildContext context) {
    switch (periodFilter) {
      case FilterPeriod.monthly:
        onChangeDate(context, DateTime(currentDate.year, currentDate.month - 1, 1));
      case FilterPeriod.weekly:
        onChangeDate(context, currentDate.subtract(const Duration(days: 7)));
      case FilterPeriod.daily:
        onChangeDate(context, currentDate.subtract(const Duration(days: 1)));
    }
  }

  goToNextPeriod(BuildContext context) {
    switch (periodFilter) {
      case FilterPeriod.monthly:
        onChangeDate(context, DateTime(currentDate.year, currentDate.month + 1, 1));
      case FilterPeriod.weekly:
        onChangeDate(context, currentDate.add(const Duration(days: 7)));
      case FilterPeriod.daily:
        onChangeDate(context, currentDate.add(const Duration(days: 1)));
    }
  }

  handleViewChanged(BuildContext context, DateTime visibleDate) {
    final visibleMonth = DateTime(visibleDate.year, visibleDate.month, 1);
    final currentMonth = DateTime(currentDate.year, currentDate.month, 1);
    if (visibleMonth != currentMonth) {
      currentDate = visibleMonth;
      emit(ChangeCalendarTimeState());
      _viewChangedDebounce?.cancel();
      _viewChangedDebounce = Timer(const Duration(milliseconds: 600), () {
        initCalendar(context);
      });
    }
  }

  //      ┌──────────────────────────────────────────────────────────┐
  //                            refresh Calendar
  //      └──────────────────────────────────────────────────────────┘
  initCalendar(BuildContext context) async {
    if (branch == null) return;
    PopupsManager.showLoadingDialog();

    final input = BranchesCalendarUseCaseInputs(
      branchId: branch!.id,
      fromDate: dateFilter.$1,
      toDate: dateFilter.$2,
    );

    (_calendarUseCase.execute(input)).then(
      (fold) => fold.fold(
        (failure) {
          PopupsManager.showExceptionDialog(failure.message);
          context.pop();
        },
        (events) {
          PopupsManager.dismiss();
          previousDate = currentDate;
          appointmentsList.clear();

          for (var item in events.items) {
            appointmentsList.add(
              Appointment(
                id: item.order?.id,
                startTime: item.from.toLocal(),
                endTime: (item.to.compareTo(item.from) == 0
                        ? item.to.copyWith(minute: item.to.minute + 15)
                        : item.to)
                    .toLocal(),
                subject: (item.customer?.fullName).orEmpty(),
                color: _getAppointmentColor(item.order),
                notes: item.order?.colorCode ?? '',
              ),
            );
          }
          emit(BranchCalendarSuccessState());
        },
      ),
    );
  }

  Color _getAppointmentColor(ReservationOrder? order) {
    final status = order?.status;
    if (status == OrderStatus.Canceled) {
      return const Color(0xFFEF9A9A);
    }
    final base = _parseColorCode(order?.colorCode);
    if (base != null) {
      if (status == OrderStatus.Completed || status == OrderStatus.Reviewed) {
        return _darkenColor(base, 0.25);
      }
      return base;
    }
    if (status == null) return ColorManager.blue;
    return getStatusColor(status);
  }

  Color _darkenColor(Color color, double amount) {
    final hsl = HSLColor.fromColor(color);
    final lightness = (hsl.lightness - amount).clamp(0.0, 1.0).toDouble();
    return hsl.withLightness(lightness).toColor();
  }

  Color? _parseColorCode(String? hex) {
    if (hex == null || hex.isEmpty) return null;
    try {
      return Color(int.parse('FF${hex.replaceAll('#', '')}', radix: 16));
    } catch (_) {
      return null;
    }
  }

  Color getStatusColor(OrderStatus status) {
    if (status == OrderStatus.Completed) return ColorManager.blue;
    if (status == OrderStatus.Reviewed) return ColorManager.green;
    if (status == OrderStatus.InQueue || status == OrderStatus.Working) return ColorManager.primary;
    if (status == OrderStatus.Canceled) return ColorManager.red;
    if (status == OrderStatus.Pending) return ColorManager.indigo;
    return ColorManager.orange;
  }

  /* -------------------------------------------------------------------------- */
  /* Open Order Details                             */
  /* -------------------------------------------------------------------------- */
  openOrderDetails(BuildContext context, String orderId) {
    PopupsManager.showLoadingDialog();
    _orderDetailsUseCase.execute(orderId).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (order) {
              PopupsManager.dismiss();
              context.push(Routes.orderDetails, extra: order).then((_) {
                if (context.mounted) initCalendar(context);
              });
            },
          ),
        );
  }
}
