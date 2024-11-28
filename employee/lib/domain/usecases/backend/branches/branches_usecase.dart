import 'package:dartz/dartz.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class BranchesUseCase
    extends BaseUseCase<BranchesUseCaseInputs, PaginationResult<Branch>> {
  final BackendRepository _repository;

  BranchesUseCase(this._repository);
  @override
  Future<Either<Failure, PaginationResult<Branch>>> execute(
          BranchesUseCaseInputs input) async =>
      _repository.getBranches(input.request);
}

class BranchesUseCaseInputs {
  final int page;
  final int limit;
  final String sortBy;
  final SortType order;

  BranchesUseCaseInputs({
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
