import 'package:easybook/domain/usecases/backend/orders/refunded_orders_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/app_enums.dart';
import '../../../app/constants.dart';
import '../../../domain/models/backend_models.dart';
import '../../../domain/usecases/backend/orders/artist_orders_usecase.dart';
import '../../../domain/usecases/backend/orders/orders_usecase.dart';
import '../../common/freezed/freezed.dart';
import 'orders_states.dart';

class OrdersCubit extends Cubit<OrdersStates> {
  OrdersCubit(
    this._ordersUseCase,
    this._artistOrdersUseCase,
    this._refundedOrdersUseCase,
    this.branch,
    this.startDate,
    this.endDate,
  ) : super(OrdersInitState());
  static OrdersCubit get(context) => BlocProvider.of(context);
  final String? branch;
  final DateTime? startDate;
  final DateTime? endDate;
  final ArtistOrdersUseCase _artistOrdersUseCase;
  final OrdersUseCase _ordersUseCase;
  final RefundedOrdersUseCase _refundedOrdersUseCase;

  /* -------------------------------------------------------------------------- */
  /*                               Can Add Branch                               */
  /* -------------------------------------------------------------------------- */
  bool get accessAllOrders => (Constants.role == UserRole.SUPERADMIN ||
      Constants.role == UserRole.ADMIN ||
      Constants.role == UserRole.RECEPTIONIST ||
      Constants.role == UserRole.ARTISTMANAGER ||
      Constants.role == UserRole.COORDINATOR);

  PaginationObject paginationObject = PaginationObject(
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

  late DateTime fromDate = startDate ?? DateTime.now();
  late DateTime toDate = endDate ?? DateTime.now();

  DateTime? get newReservationDate {
    var diff = toDate.difference(fromDate);
    if (diff.isNegative) {
      diff *= -1;
    }
    if (diff.inDays < 1) return fromDate;
    return null;
  }

  DateTime currentDate = DateTime.now();
  updateDate(DateTime value) {
    currentDate = value;
    updateStartDate(value);
    updateEndDate(value);
    onRefresh();
  }

  updateStartDate(DateTime value) {
    fromDate = value;
    onRefresh();
  }

  updateEndDate(DateTime value) {
    toDate = value;
    onRefresh();
  }

  getOrders() {
    if (Constants.role == UserRole.ACCOUNTANT) {
      getRefundedOrders();
    } else if (accessAllOrders) {
      getAllOrders();
    } else {
      getMyOrders();
    }
  }

  onRefresh() {
    availableOrders.clear();
    paginationObject = paginationObject.copyWith(
      reachedMaxPages: false,
      currentPage: 0,
    );
    getOrders();
  }

  changeOrderStatus(List<OrderStatus>? status) {
    paginationObject = paginationObject.copyWith(orderStatus: status);
  }

  changePaymentStatus(List<OrderPaymentStatus>? status) {
    paginationObject = paginationObject.copyWith(paymentStatus: status);
  }

  changeServiceFilter(String? id) {
    paginationObject = paginationObject.copyWith(serviceId: id);
  }

  onTextSearch(String text) {
    paginationObject = paginationObject.copyWith(filterText: text);
    onRefresh();
  }

  /* -------------------------------------------------------------------------- */
  /*                                Call Use Case                               */
  /* -------------------------------------------------------------------------- */
  bool loadingOrders = false;
  final List<ReservationOrder> availableOrders = [];
  getAllOrders() async {
    if (loadingOrders) return;
    if (paginationObject.reachedMaxPages) return;
    paginationObject = paginationObject.copyWith(
        currentPage: paginationObject.currentPage + 1);
    loadingOrders = true;
    emit(GetOrdersLoadingState());

    final input = OrdersUseCaseInputs(
      page: paginationObject.currentPage,
      limit: paginationObject.limit,
      branchId: branch,
      fromDate: fromDate,
      filterText: paginationObject.filterText,
      toDate: toDate.copyWith(day: toDate.day + 1),
      orderStatus: Constants.role == UserRole.COORDINATOR ? 'Pending' : null,
    );

    (await _ordersUseCase.execute(input)).fold(
      (failure) {
        loadingOrders = false;
        emit(GetOrdersErrorState());
      },
      (result) {
        if (result.items.length < paginationObject.limit) {
          paginationObject = paginationObject.copyWith(reachedMaxPages: true);
        }

        // Filter orders based on UserRole and reservation.startTime
        if (Constants.role == UserRole.COORDINATOR) {
          final now = DateTime.now();

          // Include reservations with start time before the current time
          final filteredItems = result.items.where((order) {
            return order.reservation!.startTime.isBefore(now);
          }).toList();

          availableOrders.addAll(filteredItems);
        } else {
          // Add all items for non-coordinator roles
          availableOrders.addAll(result.items);
        }

        loadingOrders = false;
        emit(GetOrdersSuccessState());
      },
    );
  }

  getMyOrders() async {
    if (loadingOrders) return;
    if (paginationObject.reachedMaxPages) return;
    paginationObject = paginationObject.copyWith(
        currentPage: paginationObject.currentPage + 1);

    loadingOrders = true;
    emit(GetOrdersLoadingState());

    final input = OrdersUseCaseInputs(
      page: paginationObject.currentPage,
      limit: paginationObject.limit,
      orderStatus: paginationObject.orderStatus
          ?.map((item) => item.serverName)
          .join(","),
      fromDate: fromDate,
      toDate: toDate.add(const Duration(days: 1)).copyWith(hour: 0, minute: 0),
    );

    final input2 = ArtistOrdersUseCaseInputs(
      page: paginationObject.currentPage,
      limit: paginationObject.limit,
      date: currentDate,
      paymentStatus: paginationObject.paymentStatus
          ?.map((item) => item.serverName)
          .join(","),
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
        loadingOrders = false;
        if (result.items.length < paginationObject.limit) {
          paginationObject = paginationObject.copyWith(reachedMaxPages: true);
        }
        availableOrders.addAll(result.items);
        emit(GetOrdersSuccessState());
      },
    );
  }

  getRefundedOrders() async {
    emit(GetOrdersLoadingState());
    if (loadingOrders) return;
    loadingOrders = true;
    final input = RefundedOrdersUseCaseInputs(
      fromDate: fromDate,
      toDate: toDate.copyWith(day: toDate.day + 1),
    );

    (await _refundedOrdersUseCase.execute(input)).fold(
      (failure) {
        emit(GetOrdersErrorState());
      },
      (result) {
        loadingOrders = false;
        availableOrders.clear();
        availableOrders.addAll(result.items);

        emit(GetOrdersSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                              Pop Order Deatils                             */
  /* -------------------------------------------------------------------------- */
  onPopOrderDetails() {
    emit(PopOrderState());
  }
}
