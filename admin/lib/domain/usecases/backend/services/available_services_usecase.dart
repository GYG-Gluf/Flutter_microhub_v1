import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class SystemServicesUseCase extends BaseUseCase<ServicesUseCaseInputs,
    PaginationResult<SystemService>> {
  final BackendRepository _repository;

  SystemServicesUseCase(this._repository);
  @override
  Future<Either<Failure, PaginationResult<SystemService>>> execute(
          ServicesUseCaseInputs input) async =>
      _repository.getAvaialableServices(input.request);
}

class ServicesUseCaseInputs {
  final int page;
  final int limit;
  final String sortBy;
  final SortType order;

  ServicesUseCaseInputs({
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
