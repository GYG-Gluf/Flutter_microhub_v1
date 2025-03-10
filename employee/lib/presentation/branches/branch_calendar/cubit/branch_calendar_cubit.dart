import 'package:calendar_view/calendar_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/usecases/backend/branches/branch_calendar_usecase.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/app_enums.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/branches/branches_usecase.dart';
import '../../../../domain/usecases/backend/orders/order_details_usecase.dart';
import '../../../resources/color_manager.dart';
import 'branch_calendar_states.dart';

class BranchCalendarCubit extends Cubit<BranchCalendarStates> {
  BranchCalendarCubit(
    this._calendarUseCase,
    this._orderDetailsUseCase,
    this._myBranchUseCase,
  ) : super(BranchCalendarInitState());
  static BranchCalendarCubit get(context) => BlocProvider.of(context);
  final BranchesCalendarUseCase _calendarUseCase;
  final OrderDetailsUseCase _orderDetailsUseCase;
  final BranchesUseCase _myBranchUseCase;
  final calendarEventsController = EventController();

  //      ┌──────────────────────────────────────────────────────────┐
  //                          Change Calendar type
  //      └──────────────────────────────────────────────────────────┘
  FilterPeriod periodFilter = FilterPeriod.monthly;
  changePeriodFilter(BuildContext context, FilterPeriod value,
      {bool updateCalendar = true}) {
    periodFilter = value;
    emit(ChangeCalendarTimeState());
    if (updateCalendar) {
      initCalendar(context);
    }
  }

  //      ┌──────────────────────────────────────────────────────────┐
  //                           Change Start Date
  //      └──────────────────────────────────────────────────────────┘
  DateTime oldDate = DateTime.now().copyWith(day: 1);
  DateTime currentDate = DateTime.now().copyWith(day: 1);
  Future onChangeDate(BuildContext context, DateTime date,
      {bool updateCalendar = true}) async {
    currentDate = date;
    if (updateCalendar) {
      initCalendar(context);
    }
  }

  //      ┌──────────────────────────────────────────────────────────┐
  //                           Calculate To Date
  //      └──────────────────────────────────────────────────────────┘
  DateTime get nextDate {
    final toDate = currentDate.copyWith(hour: 23, minute: 59, second: 59);
    return switch (periodFilter) {
      FilterPeriod.daily => toDate,
      FilterPeriod.weekly => toDate.add(const Duration(days: 6)),
      FilterPeriod.monthly => toDate.add(const Duration(days: 29)),
    };
  }

  /* -------------------------------------------------------------------------- */
  /*                                Get My Branch                               */
  /* -------------------------------------------------------------------------- */
  Branch? myBranch;
  getBranches(BuildContext context) async {
    PopupsManager.showLoadingDialog();
    emit(GetBranchesLoadingState());
    final input = BranchesUseCaseInputs(
      page: 1,
      limit: 1000,
      sortBy: Constants.empty,
      order: SortType.ASC,
    );

    (await _myBranchUseCase.execute(input)).fold(
      (failure) {
        PopupsManager.showExceptionDialog(failure.message);
        context.pop();
      },
      (result) {
        if (result.items.isNotEmpty) {
          myBranch = result.items.first;
          emit(GetBranchesSuccessState());
          initCalendar(context);
        } else {
          PopupsManager.showExceptionDialog(AppStrings.defaultError.tr());
        }
      },
    );
  }

  //      ┌──────────────────────────────────────────────────────────┐
  //                            refresh Calendar
  //      └──────────────────────────────────────────────────────────┘
  initCalendar(BuildContext context) async {
    PopupsManager.showLoadingDialog();
    final input = BranchesCalendarUseCaseInputs(
      branchId: myBranch!.id,
      fromDate: currentDate.copyWith(hour: 0, minute: 0),
      toDate: nextDate,
    );
    (_calendarUseCase.execute(input)).then(
      (fold) => fold.fold(
        (failure) {
          PopupsManager.showExceptionDialog(failure.message);
          context.pop();
        },
        (events) {
          PopupsManager.dismiss();
          calendarEventsController.removeWhere((_) => true);

          calendarEventsController
              .removeAll(calendarEventsController.getEventsOnDay(oldDate));
          oldDate = currentDate;

          for (var item in events.items) {
            addCalendarEvent(context, item);
          }
        },
      ),
    );
  }

  addCalendarEvent(BuildContext context, ActiveTimeSlot event) {
    calendarEventsController.add(
      CalendarEventData(
        title:
            "${(event.customer?.fullName).orEmpty()} ${(event.order?.status?.localName).orEmpty()} ${event.from.toLocal().localTimeFormat}",
        event: event.order?.id,
        date: event.from.toLocal(),
        titleStyle: context.textTheme.headlineSmall
            ?.copyWith(color: ColorManager.white),
        color: event.order?.status == null
            ? ColorManager.blue
            : getStatusColor(event.order!.status!),
        startTime: event.from.toLocal(),
        endTime: (event.to.compareTo(event.from) == 0
                ? event.to.copyWith(minute: event.to.minute + 15)
                : event.to)
            .toLocal(),
      ),
    );
  }

  Color getStatusColor(OrderStatus status) {
    if (status == OrderStatus.Completed) {
      return ColorManager.blue;
    }
    if (status == OrderStatus.Reviewed) {
      return ColorManager.green;
    }
    if (status == OrderStatus.InQueue || status == OrderStatus.Working) {
      return ColorManager.primary;
    }

    if (status == OrderStatus.Canceled) return ColorManager.red;
    if (status == OrderStatus.Pending) return ColorManager.indigo;

    return ColorManager.orange;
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
