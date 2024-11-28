import 'package:easybook/app/di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/app_enums.dart';
import '../../../app/constants.dart';
import '../../../domain/models/backend_models.dart';
import '../../../domain/usecases/backend/branches/branches_usecase.dart';
import '../../../domain/usecases/backend/orders/artist_orders_usecase.dart';
import '../../../domain/usecases/backend/orders/orders_usecase.dart';
import '../../../domain/usecases/backend/reservations/reservations_usecase.dart';
import '../../common/freezed/freezed.dart';
import 'orders_states.dart';

class OrdersCubit extends Cubit<OrdersStates> {
  OrdersCubit(this._ordersUseCase, this._artistOrdersUseCase, this.branch)
      : super(OrdersInitState());
  static OrdersCubit get(context) => BlocProvider.of(context);
  final String? branch;
  final ArtistOrdersUseCase _artistOrdersUseCase;
  final OrdersUseCase _ordersUseCase;

  /* -------------------------------------------------------------------------- */
  /*                               Can Add Branch                               */
  /* -------------------------------------------------------------------------- */
  bool get accessAllOrders => (Constants.role == UserRole.SUPERADMIN ||
      Constants.role == UserRole.ADMIN ||
      Constants.role == UserRole.RECEPTIONIST ||
      Constants.role == UserRole.ARTISTMANAGER ||
      Constants.role == UserRole.COORDINATOR);

  PaginationObject paginationObject = PaginationObject(
    4,
    0,
    false,
    Constants.empty,
    SortType.DESC,
    null,
    null,
    null,
    null,
  );

  DateTime currentDate = DateTime.now();
  updateDate(DateTime value) {
    currentDate = value;
    onRefresh();
  }

  getOrders() {
    if (accessAllOrders) {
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

  changeOrderStatus(OrderStatus? status) {
    paginationObject = paginationObject.copyWith(orderStatus: status);
  }

  changePaymentStatus(OrderPaymentStatus? status) {
    paginationObject = paginationObject.copyWith(paymentStatus: status);
  }

  changeServiceFilter(String? id) {
    paginationObject = paginationObject.copyWith(serviceId: id);
  }

  onTextSearch(String text) {
    paginationObject = paginationObject.copyWith(employeeName: text);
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
      date: currentDate,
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

        availableOrders.addAll(result.items);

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
      orderStatus: paginationObject.orderStatus?.serverName,
      paymentStatus: paginationObject.paymentStatus?.serverName,
      fromDate: currentDate.copyWith(hour: 0, minute: 0),
      toDate:
          currentDate.add(const Duration(days: 1)).copyWith(hour: 0, minute: 0),
    );

    final input2 = ArtistOrdersUseCaseInputs(
      page: paginationObject.currentPage,
      limit: paginationObject.limit,
      date: currentDate,
      orderStatus: paginationObject.orderStatus?.serverName,
      paymentStatus: paginationObject.paymentStatus?.serverName,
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

  /* -------------------------------------------------------------------------- */
  /*                              Pop Order Deatils                             */
  /* -------------------------------------------------------------------------- */
  onPopOrderDetails() {
    emit(PopOrderState());
  }
}
