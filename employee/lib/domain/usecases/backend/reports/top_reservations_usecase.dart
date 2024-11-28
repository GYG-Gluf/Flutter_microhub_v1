import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class TopReservationsUseCase
    extends BaseUseCase<TopReservationsUseCaseInputs, List<TopReservation>> {
  final BackendRepository _repository;

  TopReservationsUseCase(this._repository);
  @override
  Future<Either<Failure, List<TopReservation>>> execute(
          TopReservationsUseCaseInputs input) async =>
      _repository.getTopReservations(input.request);
}

class TopReservationsUseCaseInputs {
  final String? branchId;
  final String? employeeId;
  final DateTime? fromDate;
  final DateTime? toDate;

  TopReservationsUseCaseInputs({
    this.branchId,
    this.employeeId,
    this.fromDate,
    this.toDate,
  });

  PaginationRequest get request => PaginationRequest(
        branchId: branchId,
        employeeId: employeeId,
        fromDate: fromDate?.toString().substring(0, 10),
        toDate: toDate?.toString().substring(0, 10),
      );
}
