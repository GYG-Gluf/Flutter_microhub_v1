import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class EmployeeCountUseCase
    extends BaseUseCase<EmployeeCountUseCaseInputs, int> {
  final BackendRepository _repository;

  EmployeeCountUseCase(this._repository);
  @override
  Future<Either<Failure, int>> execute(
          EmployeeCountUseCaseInputs input) async =>
      _repository.getEmployeesCount(input.request);
}

class EmployeeCountUseCaseInputs {
  final String? branchId;
  final DateTime? fromDate;
  final DateTime? toDate;

  EmployeeCountUseCaseInputs({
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
