import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class OrdersFinancialsUseCase
    extends BaseUseCase<OrdersFinancialsUseCaseInputs, FinancialOrders> {
  final BackendRepository _repository;

  OrdersFinancialsUseCase(this._repository);
  @override
  Future<Either<Failure, FinancialOrders>> execute(
          OrdersFinancialsUseCaseInputs input) async =>
      _repository.ordersFinancials(input.request);
}

class OrdersFinancialsUseCaseInputs {
  final String? branchId;
  final DateTime? fromDate;
  final DateTime? toDate;

  OrdersFinancialsUseCaseInputs({
    this.branchId,
    this.fromDate,
    this.toDate,
  });

  PaginationRequest get request => PaginationRequest(
        branchId: branchId,
        fromDate: fromDate?.toString(),
        toDate: toDate?.toString(),
      );
}
