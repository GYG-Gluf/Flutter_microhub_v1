import 'package:dartz/dartz.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class EmployeePositionsUseCase extends BaseUseCase<
    EmployeePositionsUseCaseInputs, List<EmployeePosition>> {
  final BackendRepository _repository;

  EmployeePositionsUseCase(this._repository);
  @override
  Future<Either<Failure, List<EmployeePosition>>> execute(
          EmployeePositionsUseCaseInputs input) async =>
      _repository.getEmployeePositions(input.request);
}

class EmployeePositionsUseCaseInputs {
  final int page;
  final int limit;
  final String sortBy;
  final SortType order;

  EmployeePositionsUseCaseInputs({
    required this.page,
    required this.limit,
    required this.sortBy,
    required this.order,
  });

  PaginationRequest get request => PaginationRequest(
        page: page,
        limit: limit,
        sortBy: sortBy,
        order: order,
      );
}
