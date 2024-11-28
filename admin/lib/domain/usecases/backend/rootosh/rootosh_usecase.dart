import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class RootoshUseCase
    extends BaseUseCase<RootoshUseCaseInputs, PaginationResult<Rootosh>> {
  final BackendRepository _repository;

  RootoshUseCase(this._repository);
  @override
  Future<Either<Failure, PaginationResult<Rootosh>>> execute(
          RootoshUseCaseInputs input) async =>
      _repository.getRootosh(input.request);
}

class RootoshUseCaseInputs {
  final int page;
  final int limit;
  final String sortBy;
  final SortType order;

  RootoshUseCaseInputs({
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
