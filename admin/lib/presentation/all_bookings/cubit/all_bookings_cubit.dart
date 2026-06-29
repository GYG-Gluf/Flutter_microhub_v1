import 'package:easybook/app/app_enums.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/domain/usecases/backend/orders/orders_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'all_bookings_states.dart';

class AllBookingsCubit extends Cubit<AllBookingsStates> {
  AllBookingsCubit(this._ordersUseCase) : super(AllBookingsInitState());
  static AllBookingsCubit get(context) => BlocProvider.of(context);
  final OrdersUseCase _ordersUseCase;

  OrderStatus? selectedStatus;
  String searchText = '';
  bool loading = false;
  int _currentPage = 0;
  bool _reachedMax = false;

  static const int _limit = 20;

  final List<ReservationOrder> orders = [];

  Map<String, List<ReservationOrder>> get groupedOrders {
    final map = <String, List<ReservationOrder>>{};
    for (final order in orders) {
      final d = order.date.toLocal();
      final key =
          "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
      map.putIfAbsent(key, () => []).add(order);
    }
    return map;
  }

  void setStatus(OrderStatus? status) {
    selectedStatus = status;
    refresh();
  }

  void setSearch(String text) {
    searchText = text;
    refresh();
  }

  void refresh() {
    orders.clear();
    _currentPage = 0;
    _reachedMax = false;
    _fetch();
  }

  void loadMore() {
    if (!loading && !_reachedMax) _fetch();
  }

  Future<void> _fetch() async {
    if (loading || _reachedMax) return;
    loading = true;
    _currentPage++;
    if (_currentPage == 1) emit(AllBookingsLoadingState());

    final input = OrdersUseCaseInputs(
      page: _currentPage,
      limit: _limit,
      filterText: searchText.isNotEmpty ? searchText : null,
      orderStatus: selectedStatus?.serverName,
    );

    (await _ordersUseCase.execute(input)).fold(
      (failure) {
        loading = false;
        emit(AllBookingsErrorState(failure.message));
      },
      (result) {
        if (result.items.length < _limit) _reachedMax = true;
        orders.addAll(result.items);
        loading = false;
        emit(AllBookingsSuccessState());
      },
    );
  }
}
