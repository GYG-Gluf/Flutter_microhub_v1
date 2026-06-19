import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class BranchAvailableTimeSlotsUseCase
    extends BaseUseCase<BranchAvailableTimeInputs, List<TimeSlot>> {
  final BackendRepository _repository;

  BranchAvailableTimeSlotsUseCase(this._repository);
  @override
  Future<Either<Failure, List<TimeSlot>>> execute(
          BranchAvailableTimeInputs input) async =>
      _repository.branchAvailableTime(
          input.branchId, input.duration, input.date);
}

class BranchAvailableTimeInputs {
  final String branchId;
  final int duration;
  final DateTime date;

  BranchAvailableTimeInputs(
      {required this.branchId, required this.duration, required this.date});
}
