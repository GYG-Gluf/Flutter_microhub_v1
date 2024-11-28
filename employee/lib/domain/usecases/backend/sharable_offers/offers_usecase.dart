import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class SharableOffersUseCase
    extends BaseUseCase<SharableOffersUseCaseInputs, List<Offer>> {
  final BackendRepository _repository;

  SharableOffersUseCase(this._repository);
  @override
  Future<Either<Failure, List<Offer>>> execute(
          SharableOffersUseCaseInputs input) async =>
      _repository.getSharableOffers(input.request);
}

class SharableOffersUseCaseInputs {
  final int page;
  final int limit;
  final String sortBy;
  final SortType order;

  SharableOffersUseCaseInputs({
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
