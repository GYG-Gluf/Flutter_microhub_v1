import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class RefundedOrdersUseCase extends BaseUseCase<RefundedOrdersUseCaseInputs,
    UnPaginationResult<ReservationOrder>> {
  final BackendRepository _repository;

  RefundedOrdersUseCase(this._repository);
  @override
  Future<Either<Failure, UnPaginationResult<ReservationOrder>>> execute(
          RefundedOrdersUseCaseInputs input) async =>
      _repository.getRefundedOrders(input.request);
}

class RefundedOrdersUseCaseInputs {
  final DateTime? fromDate;
  final DateTime? toDate;

  RefundedOrdersUseCaseInputs({
    this.fromDate,
    this.toDate,
  });

  DateRangeRequest get request => DateRangeRequest(
        fromDate: fromDate?.toString().substring(0, 10),
        toDate: toDate?.toString().substring(0, 10),
      );
}
