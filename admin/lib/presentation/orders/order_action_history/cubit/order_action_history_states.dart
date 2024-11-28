
import 'package:easybook/domain/models/backend_models.dart';

abstract class OrderActionHistoryStates {}

class OrderActionHistoryInitState extends OrderActionHistoryStates {}

class OrderActionHistoryLoadingState extends OrderActionHistoryStates {}

class OrderActionHistoryErrorState extends OrderActionHistoryStates {
  final String errorMessage;

  OrderActionHistoryErrorState(this.errorMessage);
}

class OrderActionHistorySuccessState extends OrderActionHistoryStates {
  final List<OrderAction> orderActions;

  OrderActionHistorySuccessState(this.orderActions);
}

