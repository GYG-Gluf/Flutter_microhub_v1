import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class OrdersByEmployeeUseCase extends BaseUseCase<OrdersByEmployeeUseCaseInputs,
    UnPaginationResult<ReservationOrder>> {
  final BackendRepository _repository;

  OrdersByEmployeeUseCase(this._repository);
  @override
  Future<Either<Failure, UnPaginationResult<ReservationOrder>>> execute(
          OrdersByEmployeeUseCaseInputs input) async =>
      _repository.getOrdersByEmployee(input.request,input.empId);
}

class OrdersByEmployeeUseCaseInputs {
  final DateTime? fromDate;
  final DateTime? toDate;
 final String empId;

  OrdersByEmployeeUseCaseInputs({
    this.fromDate,
    this.toDate,
    required this.empId,
  });

  DateRangeRequest get request => DateRangeRequest(
        fromDate: fromDate?.toString().substring(0, 10),
        toDate: toDate?.toString().substring(0, 10),
      );
}
