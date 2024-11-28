import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class OffersUseCase
    extends BaseUseCase<OffersUseCaseInputs, PaginationResult<Offer>> {
  final BackendRepository _repository;

  OffersUseCase(this._repository);
  @override
  Future<Either<Failure, PaginationResult<Offer>>> execute(
          OffersUseCaseInputs input) async =>
      _repository.getOffers(input.request);
}

class OffersUseCaseInputs {
  final int page;
  final int limit;
  final String sortBy;
  final SortType order;

  OffersUseCaseInputs({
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
