import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/app_enums.dart';
import '../../../../app/constants.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/customers/customer_comments_usecase.dart';
import '../../../../domain/usecases/backend/orders/orders_usecase.dart';
import '../../../common/freezed/freezed.dart';
import 'cutomer_details_states.dart';

class CustomerDetailsCubit extends Cubit<CustomerDetailsStates> {
  CustomerDetailsCubit(
      this.customer, this._reservationsUseCase, this._commentsUseCase)
      : super(CutomerDetailsInitState());
  static CustomerDetailsCubit get(context) => BlocProvider.of(context);
  final Customer customer;

  final OrdersUseCase _reservationsUseCase;
  final CustomerCommentsUseCase _commentsUseCase;
  bool loadingReservations = false;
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

  changeOrderStatus(List<OrderStatus>? status) {
    paginationObject = paginationObject.copyWith(orderStatus: status);
  }

  changePaymentStatus(List<OrderPaymentStatus>? status) {
    paginationObject = paginationObject.copyWith(paymentStatus: status);
  }

  changeServiceFilter(String? id) {
    paginationObject = paginationObject.copyWith(serviceId: id);
  }

  /* -------------------------------------------------------------------------- */
  /*                                Call Use Case                               */
  /* -------------------------------------------------------------------------- */
  final List<ReservationOrder> availableReservations = [];
  getReservations({bool force = false}) async {
    if (loadingReservations) return;
    if (paginationObject.reachedMaxPages && !force) return;

    paginationObject = paginationObject.copyWith(
        currentPage: paginationObject.currentPage + 1);

    if (force) {
      paginationObject = paginationObject.copyWith(
        currentPage: 1,
        reachedMaxPages: false,
      );
      availableReservations.clear();
    }

    loadingReservations = true;
    emit(GetReservationsLoadingState());

    final input = OrdersUseCaseInputs(
      page: paginationObject.currentPage,
      limit: paginationObject.limit,
      customerId: customer.id,
      orderStatus: paginationObject.orderStatus?.map((item) => item.serverName).join(","),
      paymentStatus: paginationObject.paymentStatus?.map((item) => item.serverName).join(","),
      serviceId: paginationObject.serviceId,
    );

    (await _reservationsUseCase.execute(input)).fold(
      (failure) {
        loadingReservations = false;
        emit(GetReservationsErrorState());
      },
      (result) {
        if (result.items.length < paginationObject.limit) {
          paginationObject = paginationObject.copyWith(reachedMaxPages: true);
        }

        availableReservations.addAll(result.items);
        loadingReservations = false;
        emit(GetReservationsSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                              Get Last Comments                             */
  /* -------------------------------------------------------------------------- */
  final List<OrderComment> availableComments = [];
  bool loadingComments = false;
  getComments() async {
    loadingComments = true;
    availableComments.clear();
    emit(LastCommentsLoadingState());

    final input = CustomerCommentsUseCaseInputs(
      id: customer.id,
      page: 1,
      limit: 2,
      sort: SortType.DESC,
    );

    (await _commentsUseCase.execute(input)).fold(
      (failure) {
        loadingComments = false;
        emit(LastCommentsErrorState());
      },
      (result) {
        availableComments.addAll(result.items);
        loadingComments = false;
        emit(LastCommentsSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                              Pop Order Deatils                             */
  /* -------------------------------------------------------------------------- */
  onPopOrderDetails() {
    getReservations(force: true);
  }
}
