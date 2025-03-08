import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ReservationsUseCase extends BaseUseCase<ReservationsUseCaseInputs,
    PaginationResult<Reservation>> {
  final BackendRepository _repository;

  ReservationsUseCase(this._repository);
  @override
  Future<Either<Failure, PaginationResult<Reservation>>> execute(
          ReservationsUseCaseInputs input) async =>
      _repository.getReservations(input.request);
}

class ReservationsUseCaseInputs {
  final int page;
  final int limit;
  final String? branchId;
  final String timeZoneName;

  ReservationsUseCaseInputs({
    required this.page,
    required this.limit,
    required this.branchId,
    required this.timeZoneName,
  });

  PaginationRequest get request => PaginationRequest(
        page: page,
        limit: limit,
        branchId: branchId,
        timeZoneName: timeZoneName,
      );
}
