import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/app_enums.dart';
import '../../../../app/constants.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/customers/customer_comments_usecase.dart';
import '../../../../domain/usecases/backend/orders/orders_usecase.dart';
import '../../../common/freezed/freezed.dart';
import 'cutomer_comments_states.dart';

class CustomerCommentsCubit extends Cubit<CustomerCommentsStates> {
  CustomerCommentsCubit(
      this.customer, this._reservationsUseCase, this._commentsUseCase)
      : super(CutomerDetailsInitState());
  static CustomerCommentsCubit get(context) => BlocProvider.of(context);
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

  /* -------------------------------------------------------------------------- */
  /*                              Get Last Comments                             */
  /* -------------------------------------------------------------------------- */
  final List<OrderComment> availableComments = [];
  bool loadingComments = false;
  getComments() async {

      if (paginationObject.reachedMaxPages) return;
    paginationObject = paginationObject.copyWith(
        currentPage: paginationObject.currentPage + 1);
    loadingComments = true;
    emit(LastCommentsLoadingState());
    final input = CustomerCommentsUseCaseInputs(
      id: customer.id,
      page: paginationObject.currentPage,
      limit: paginationObject.limit,
   
        sort: SortType.DESC,
    );
    (await _commentsUseCase.execute(input)).fold(
      (failure) {
        loadingComments = false;
        emit(LastCommentsErrorState());
      },
      (result) {
        if (result.items.length < paginationObject.limit) {
          paginationObject = paginationObject.copyWith(reachedMaxPages: true);
        }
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
    emit(PopOrderState());
  }
}
