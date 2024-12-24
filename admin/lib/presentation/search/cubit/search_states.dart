import 'package:easybook/data/network/handlers/failure.dart';

import '../../../domain/models/backend_models.dart';

abstract class SearchStates {
  final String filterText;

  SearchStates(this.filterText);
}

class SearchInitialState extends SearchStates {
  SearchInitialState(super.filterText);
}

class SearchLoadingState extends SearchStates {
  SearchLoadingState(super.filterText);
}

class SearchErrorState extends SearchStates {
  final Failure failure;
  SearchErrorState(super.filterText, this.failure);
}

class SearchSuccessState extends SearchStates {
  final List<Customer> customers;
  final List<ReservationOrder> orders;
  SearchSuccessState(super.filterText, this.customers, this.orders);
}
