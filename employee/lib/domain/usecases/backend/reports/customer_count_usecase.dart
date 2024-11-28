import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CustomerCountUseCase
    extends BaseUseCase<CustomerCountUseCaseInputs, int> {
  final BackendRepository _repository;

  CustomerCountUseCase(this._repository);
  @override
  Future<Either<Failure, int>> execute(
          CustomerCountUseCaseInputs input) async =>
      _repository.getCustomersCount(input.request);
}

class CustomerCountUseCaseInputs {
  final String? branchId;
  final DateTime? fromDate;
  final DateTime? toDate;

  CustomerCountUseCaseInputs({
    this.branchId,
    this.fromDate,
    this.toDate,
  });

  PaginationRequest get request => PaginationRequest(
        branchId: branchId,
        fromDate: fromDate?.toString().substring(0, 10),
        toDate: toDate?.toString().substring(0, 10),
      );
}
