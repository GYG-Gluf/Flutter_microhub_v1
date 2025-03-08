import 'package:easybook/domain/usecases/backend/orders/orders_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/app_enums.dart';
import '../../../app/constants.dart';
import '../../../domain/models/backend_models.dart';
import '../../../domain/usecases/backend/branches/branches_usecase.dart';
import '../../../domain/usecases/backend/reservations/reservations_usecase.dart';
import '../../common/freezed/freezed.dart';
import 'reservations_states.dart';

class ReservationsCubit extends Cubit<ReservationsStates> {
  ReservationsCubit(this._reservationsUseCase, this._branchesUseCase)
      : super(ReservationsInitState());
  static ReservationsCubit get(context) => BlocProvider.of(context);
  final OrdersUseCase _reservationsUseCase;
  final BranchesUseCase _branchesUseCase;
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

  refreshView() {
    emit(RefreshViewState());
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

  onRefresh() {
    availableReservations.clear();
    paginationObject = paginationObject.copyWith(
      reachedMaxPages: false,
      currentPage: 0,
    );
    getReservations();
  }

  onTextSearch(String text) {
    paginationObject = paginationObject.copyWith(filterText: text);
    onRefresh();
  }

  /* -------------------------------------------------------------------------- */
  /*                                Call Use Case                               */
  /* -------------------------------------------------------------------------- */
  final List<ReservationOrder> availableReservations = [];
  getReservations() async {
    if (loadingReservations) return;
    if (paginationObject.reachedMaxPages) return;

    paginationObject = paginationObject.copyWith(
      currentPage: paginationObject.currentPage + 1,
    );

    loadingReservations = true;

    emit(GetReservationsLoadingState());

    final input = OrdersUseCaseInputs(
      page: paginationObject.currentPage,
      limit: paginationObject.limit,
      filterText: paginationObject.filterText,
      branchId: selectedBranch?.id,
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
  /*                             On Add Reservation                             */
  /* -------------------------------------------------------------------------- */
  onAddReservation(ReservationOrder r) {
    availableReservations.add(r);
    emit(GetReservationsSuccessState());
  }

  /* -------------------------------------------------------------------------- */
  /*                             Available Branches                             */
  /* -------------------------------------------------------------------------- */
  bool loadingBranches = false;
  List<Branch> availableBranches = [];
  Branch? selectedBranch;
  getBranches() async {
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
        availableBranches.addAll(result.items);
        loadingBranches = false;
        emit(GetBranchesSuccessState());
      },
    );
  }

  onSelectBranch(Branch? b) {
    if (loadingReservations) return;
    selectedBranch = b;

    onRefresh();
    emit(SelectBranchState());
  }
}
