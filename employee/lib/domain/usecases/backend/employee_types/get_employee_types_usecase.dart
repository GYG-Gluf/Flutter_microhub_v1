import 'package:dartz/dartz.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class EmployeeTypesUseCase
    extends BaseUseCase<EmployeeTypesUseCaseInputs, List<EmployeeType>> {
  final BackendRepository _repository;

  EmployeeTypesUseCase(this._repository);
  @override
  Future<Either<Failure, List<EmployeeType>>> execute(
          EmployeeTypesUseCaseInputs input) async =>
      _repository.getEmployeeTypes(input.request);
}

class EmployeeTypesUseCaseInputs {
  final int page;
  final int limit;
  final String sortBy;
  final SortType order;

  EmployeeTypesUseCaseInputs({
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
