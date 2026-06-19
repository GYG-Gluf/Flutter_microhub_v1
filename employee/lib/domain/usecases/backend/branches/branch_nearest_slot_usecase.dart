import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class BranchNearestSlotUseCase
    extends BaseUseCase<BranchNearestSlotUseCaseInputs, TimeSlot> {
  final BackendRepository _repository;

  BranchNearestSlotUseCase(this._repository);
  @override
  Future<Either<Failure, TimeSlot>> execute(
          BranchNearestSlotUseCaseInputs input) async =>
      _repository.branchNearestTimeSlot(
        input.branchId,
        input.services.map((item) => item.id).toList(),
        input.rootosh.map((item) => item.id).toList(),
      );
}

class BranchNearestSlotUseCaseInputs {
  final String branchId;
  final List<SystemService> services;
  final List<Rootosh> rootosh;

  BranchNearestSlotUseCaseInputs({
    required this.branchId,
    required this.services,
    required this.rootosh,
  });
}
