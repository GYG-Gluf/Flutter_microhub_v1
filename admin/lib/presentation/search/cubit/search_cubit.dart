import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/domain/usecases/backend/customers/customers_usecase.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/usecases/backend/customers/get_cutomer_usecase.dart';
import '../../../domain/usecases/backend/customers/searh_filter_usecase.dart';
import '../../../domain/usecases/backend/orders/order_details_usecase.dart';
import '../../resources/popups_manager.dart';
import '../../resources/routes_manager.dart';
import '../../resources/strings_manager.dart';
import 'search_states.dart';

class SearchCubit extends Cubit<SearchStates> {
  SearchCubit(this._customersUseCase)
      : super(SearchInitialState(Constants.empty));
  static SearchCubit get(context) => BlocProvider.of(context);
  final SearchFilterUseCase _customersUseCase;
  filterData(String value) {
    if (state is SearchLoadingState) return;
    emit(SearchLoadingState(value));
    _customersUseCase
        .execute(
          SearchFilterUseCaseInputs(page: 1, limit: 100, keyword: value),
        )
        .then(
          (usecase) => usecase.fold(
            (failure) => emit(SearchErrorState(value, failure)),
            (result) => emit(SearchSuccessState(
              value,
              result.customers,
              result.orders,
            )),
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                             Open Order Details                             */
  /* -------------------------------------------------------------------------- */
  openOrderDetails(BuildContext context, String orderId) {
    FocusManager.instance.primaryFocus?.unfocus();
    PopupsManager.showLoadingDialog();
    instance<OrderDetailsUseCase>().execute(orderId).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (order) {
              PopupsManager.dismiss();
              context.push(Routes.orderDetails, extra: order);
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                                Open Customer                               */
  /* -------------------------------------------------------------------------- */

  getCustomer(BuildContext context, String phone) async {
    FocusManager.instance.primaryFocus?.unfocus();

    PopupsManager.showLoadingDialog();
    instance<GetCustomerUseCase>().execute(phone).then(
          (usecase) => usecase.fold(
            (failure) {
              PopupsManager.showExceptionDialog(
                  AppStrings.customerNotFound.tr());
            },
            (result) {
              PopupsManager.dismiss();
              context.push(Routes.customerDetails, extra: result);
            },
          ),
        );
  }
}
