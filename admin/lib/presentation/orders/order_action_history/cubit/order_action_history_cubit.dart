
import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../domain/models/backend_models.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../../domain/usecases/backend/orders/order_action_history.dart';
import 'order_action_history_states.dart';

class OrderActionHistoryCubit extends Cubit<OrderActionHistoryStates> {

  OrderActionHistoryCubit(this._orderActionHistoryUseCase)
      : super(OrderActionHistoryInitState());

  static OrderActionHistoryCubit get(context) => BlocProvider.of(context);

  final OrderActionHistoryUseCase _orderActionHistoryUseCase;

  List<OrderAction> orderActions = [];

  Future<void> getOrderActionHistory(String orderId) async {
    emit(OrderActionHistoryLoadingState());

    final result = await _orderActionHistoryUseCase.execute(orderId);

    result.fold(
          (failure) {
        PopupsManager.showExceptionDialog(failure.message);
        emit(OrderActionHistoryErrorState(failure.message));
      },
          (data) {
        orderActions = data.items;
        // PopupsManager.showSuccessDialog(AppStrings.gettingOrderHistorySuc.tr());
        emit(OrderActionHistorySuccessState(orderActions));
            },
    );
  }

}
