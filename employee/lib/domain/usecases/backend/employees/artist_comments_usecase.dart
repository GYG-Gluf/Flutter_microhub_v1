import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ArtistCommentsUseCase extends BaseUseCase<ArtistCommentsUseCaseInputs,
    PaginationResult<OrderComment>> {
  final BackendRepository _repository;

  ArtistCommentsUseCase(this._repository);
  @override
  Future<Either<Failure, PaginationResult<OrderComment>>> execute(
          ArtistCommentsUseCaseInputs input) async =>
      _repository.artistComments(input.id, input.request);
}

class ArtistCommentsUseCaseInputs {
  final String id;
  final int page;
  final int limit;
  final String? branch;
  final String? sortBy;
  final SortType? sort;

  ArtistCommentsUseCaseInputs({
    required this.id,
    required this.page,
    required this.limit,
    this.branch,
    this.sortBy,
    this.sort,
  });

  PaginationRequest get request => PaginationRequest(
        page: page,
        limit: limit,
        branchId: branch,
        sortBy: sortBy,
        sort: sort?.name,
      );
}
