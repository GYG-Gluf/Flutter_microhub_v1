import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ChangeOrderBranchUseCase
    extends BaseUseCase<ChangeOrderBranchUseCaseInputs, void> {
  final BackendRepository _repository;

  ChangeOrderBranchUseCase(this._repository);
  @override
  Future<Either<Failure, void>> execute(
          ChangeOrderBranchUseCaseInputs input) async =>
      _repository.changeReservationBranch(
        input.reservationId,
        input.branch,
        input.startTime,
        input.day,
      );
}

class ChangeOrderBranchUseCaseInputs {
  final String reservationId;
  final String branch;
  final String startTime;
  final String day;
  ChangeOrderBranchUseCaseInputs({
    required this.reservationId,
    required this.branch,
    required this.startTime,
    required this.day,
  });
}
