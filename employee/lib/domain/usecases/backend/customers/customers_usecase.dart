import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CustomersUseCase
    extends BaseUseCase<CustomersUseCaseInputs, PaginationResult<Customer>> {
  final BackendRepository _repository;

  CustomersUseCase(this._repository);
  @override
  Future<Either<Failure, PaginationResult<Customer>>> execute(
          CustomersUseCaseInputs input) async =>
      _repository.getAllCustomers(input.request);
}

class CustomersUseCaseInputs {
  final int page;
  final int limit;
  final String? branch;
  final String? sortBy;
  final String? keyword;
  final SortType? order;

  CustomersUseCaseInputs({
    required this.page,
    required this.limit,
    this.branch,
    this.sortBy,
    this.keyword,
    this.order,
  });

  PaginationRequest get request => PaginationRequest(
        page: page,
        limit: limit,
        branchId: branch,
        sortBy: sortBy,
        order: order,
        keyword: keyword,
      );
}
