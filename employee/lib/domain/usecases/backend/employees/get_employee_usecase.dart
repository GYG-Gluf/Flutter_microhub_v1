import 'package:dartz/dartz.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class EmployeesUseCase
    extends BaseUseCase<EmployeesUseCaseInputs, PaginationResult<Employee>> {
  final BackendRepository _repository;

  EmployeesUseCase(this._repository);
  @override
  Future<Either<Failure, PaginationResult<Employee>>> execute(
          EmployeesUseCaseInputs input) async =>
      _repository.getEmployees(input.request);
}

class EmployeesUseCaseInputs {
  final int page;
  final int limit;
  final String sortBy;
  final String? branch;
  final String? employeeName;
  final SortType order;
  final UserRole? role;

  EmployeesUseCaseInputs({
    required this.page,
    required this.limit,
    required this.sortBy,
    required this.branch,
    required this.employeeName,
    required this.order,
    this.role,
  });

  PaginationRequest get request => PaginationRequest(
        page: page,
        limit: limit,
        sortBy: sortBy,
        order: order,
        employeeName: employeeName,
        branchId: branch,
        role: role?.name,
      );
}
