import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../domain/models/backend_models.dart';

import '../../../../app/app_enums.dart';
import '../../../../app/constants.dart';
import '../../../../domain/usecases/backend/branches/branch_available_time_usecase.dart';
import '../../../../domain/usecases/backend/employees/get_employee_usecase.dart';
import '../../../../domain/usecases/backend/orders/assign_order_usecase.dart';
import '../../../../domain/usecases/backend/orders/change_order_datetime_usecase.dart';
import '../../../../domain/usecases/backend/orders/change_order_status_usecase.dart';
import '../../../../domain/usecases/backend/orders/change_payment_status_usecase.dart';
import '../../../../domain/usecases/backend/orders/change_rootosh_order_datetime_usecase.dart';
import '../../../common/freezed/freezed.dart';
import '../../../resources/date_fromatter.dart';
import 'edit_order_states.dart';

class EditOrderCubit extends Cubit<EditOrderStates> {
  EditOrderCubit(
    this.order,
    this.onEdit,
    this._assignOrderUseCase,
    this._employeesUseCase,
    this._orderStatusUseCase,
    this._changeOrderDateTime,
    this._orderPaymentStatusUseCase,
    this._availableTimeSlotsUseCase,
    this._rootoshOrderTimeUseCase,
  ) : super(EditOrderInitState());
  static EditOrderCubit get(context) => BlocProvider.of(context);
  final ReservationOrder order;
  final Function(ReservationOrder) onEdit;
  final ChangeOrderDateTime _changeOrderDateTime;
  final ChangeRootoshOrderTimeUseCase _rootoshOrderTimeUseCase;
  final AssignOrderUseCase _assignOrderUseCase;
  final ChangeOrderStatusUseCase _orderStatusUseCase;
  final ChangeOrderPaymentStatusUseCase _orderPaymentStatusUseCase;
  final BranchAvailableTimeSlotsUseCase _availableTimeSlotsUseCase;
  late final employeeController =
      TextEditingController(text: order.artist?.enName);
  late DateTime orderDate = order.reservation!.startTime.toUtc();

  List<String> get servicies =>
      (AppConstants.isArabic ? order.serviceArabic : order.serviceEnglish)
          .split(", ");
  /* -------------------------------------------------------------------------- */
  /*                             Change Order Status                            */
  /* -------------------------------------------------------------------------- */
  changeOrderStatus(OrderStatus value) {
    PopupsManager.showLoadingDialog();

    final input = ChangeOrderStatusUseCaseInputs(
      orderId: order.id,
      status: value,
    );
    _orderStatusUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (result) {
              order.status = value;
              PopupsManager.showSuccessDialog(
                  AppStrings.updatedSuccessfully.tr());
              emit(ChangeOrderStatusSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                            Change Payment Status                           */
  /* -------------------------------------------------------------------------- */

  /* -------------------------------------------------------------------------- */
  /*                            Change Payment Status                           */
  /* -------------------------------------------------------------------------- */
  changPaymentStatus(OrderPaymentStatus value) {
    PopupsManager.showLoadingDialog();

    final input = ChangeOrderPaymentStatusUseCaseInputs(
      orderId: order.id,
      status: value,
    );
    _orderPaymentStatusUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (result) {
              order.paymentStatus = value;
              PopupsManager.showSuccessDialog(
                  AppStrings.updatedSuccessfully.tr());
              emit(ChangePaymentStatusSuccessState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Assign Artist                               */
  /* -------------------------------------------------------------------------- */
  chnageArtist(Employee e) {
    PopupsManager.showLoadingDialog();
    final input = AssignOrderUseCaseInputs(
      orderId: order.id,
      artistId: e.id,
    );
    _assignOrderUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failre) => PopupsManager.showExceptionDialog(failre.message),
            (_) {
              order.artist = e;

              onEdit(order);
              PopupsManager.showSuccessDialog(
                  AppStrings.updatedSuccessfully.tr());
              employeeController.text = e.enName;
              emit(UpdateOrderState());
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                               Available Slots                              */
  /* -------------------------------------------------------------------------- */
  bool loadingAvaiableSlots = true;
  final List<TimeSlot> availbelSlots = [];

  Duration get orderDuration {
    var durationNeeded = Duration();

    // if (durationNeeded.isNegative) {
    //   durationNeeded *= -1;
    // }

    for (SystemService item in (order.reservation?.services ?? [])) {
      durationNeeded += item.duration;
    }
    for (Rootosh item in (order.reservation?.rootosh ?? [])) {
      durationNeeded += item.duration;
    }

    return durationNeeded.inMinutes == 0
        ? Duration(minutes: 15)
        : durationNeeded;
  }

  Future getAvailableTimeSlot() async {
    if (order.reservation == null) return;

    loadingAvaiableSlots = true;
    availbelSlots.clear();

    emit(GetNearestSlotLoadingState());
    final input = BranchAvailableTimeInputs(
      branchId: order.branch!.id,
      duration: orderDuration.inMinutes,
      date: orderDate,
    );

    return await _availableTimeSlotsUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failure) {
              loadingAvaiableSlots = false;
              // PopupsManager.showExceptionDialog(failure.message);
              emit(GetNearestSlotErrorState());
            },
            (result) {
              loadingAvaiableSlots = false;
              // availbelSlots.addAll(result.items);
              availbelSlots.clear();
              for (var item in result) {
                if (availbelSlots.where((slot) {
                  var diff = slot.from.difference(item.from);
                  if (diff.isNegative) {
                    diff * -1;
                  }
                  return diff.inMinutes > 1;
                }).isEmpty) {
                  availbelSlots.add(item);
                }
              }
              availbelSlots.sort((a, b) => a.from.compareTo(b.from));
              emit(GetNearestSlotSuccessState());
            },
          ),
        );
  }

  TimeSlot? get selectedSlot {
    if (availbelSlots.isEmpty || loadingAvaiableSlots) return null;
    for (var item in availbelSlots) {
      if (item.from.minute == orderDate.minute &&
          item.from.hour == orderDate.hour) return item;
    }
    return null;
  }

  List<DateTime> get availableDates =>
      availbelSlots.map((item) => item.from).toList();

  bool checkDateAvailable(DateTime date) =>
      true; //findMatchedDates(date).isNotEmpty;

  get selectedDateTimeSlots => availbelSlots
      .where((item) =>
          orderDate.toString().substring(0, 10) ==
          item.from.toString().substring(0, 10))
      .toList();

  Iterable<DateTime> findMatchedDates(DateTime date) =>
      availableDates.where((item) =>
          item.toString().substring(0, 10) == date.toString().substring(0, 10));

  /* -------------------------------------------------------------------------- */
  /*                                 Date & Time                                */
  /* -------------------------------------------------------------------------- */

  changeDate(DateTime date) {
    orderDate =
        orderDate.copyWith(year: date.year, month: date.month, day: date.day);
    getAvailableTimeSlot();

    emit(ChangeDateState());
  }

  changeTime(DateTime date) {
    orderDate = orderDate.copyWith(hour: date.hour, minute: date.minute);
    emit(ChangeDateState());
  }

  String get regesterationTime => IntlFormatter.timeFormat(orderDate);

  saveOrderDate() {
    PopupsManager.showLoadingDialog();
    final input = ChangeOrderDateTimeInputs(
      reservationId: (order.reservation?.id).orEmpty(),
      dateTime: orderDate.toString(),
    );
    _changeOrderDateTime.execute(input).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.dismiss(),
            // (failure) => PopupsManager.showExceptionDialog(failure.message),
            (_) {
              PopupsManager.showSuccessDialog(
                  AppStrings.updatedSuccessfully.tr());
              order.date = orderDate;

              order.reservation?.endTime = orderDate.add(orderDuration);
              order.reservation?.startTime = orderDate;
              onEdit.call(order);
            },
          ),
        );
  }

  saveRootoshOrderDate() {
    PopupsManager.showLoadingDialog();
    final input = ChangeRootoshOrderTimeInputs(
      reservationId: (order.reservation?.id).orEmpty(),
      dateTime: orderDate.toString(),
    );
    _rootoshOrderTimeUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.dismiss(),
            // (failure) => PopupsManager.showExceptionDialog(failure.message),
            (_) {
              PopupsManager.showSuccessDialog(
                  AppStrings.updatedSuccessfully.tr());
              order.date = orderDate;

              order.reservation?.endTime = orderDate.add(orderDuration);
              order.reservation?.startTime = orderDate;
              onEdit.call(order);
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Employees                                 */
  /* -------------------------------------------------------------------------- */
  final EmployeesUseCase _employeesUseCase;
  final List<Employee> employees = [];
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
      filterText: _paginationObject.filterText,
      order: _paginationObject.order,
      branch: order.branch?.id,
    );

    (await _employeesUseCase.execute(input)).fold(
      (failure) {
        loadingEmployees = false;
        emit(GetEmployeesErrorState());
      },
      (result) {
        employees.clear();
        employees.addAll(result.items);

        loadingEmployees = false;
        emit(GetEmployeesSuccessState());
      },
    );
  }
}
