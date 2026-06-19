import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';
import 'branch_time_frames_usecase.dart';

class AddBranchTimeFrameUseCase
    extends BaseUseCase<BranchTimeFrameUseCaseInputs, List<BranchWorkingDay>> {
  final BackendRepository _repository;

  AddBranchTimeFrameUseCase(this._repository);
  @override
  Future<Either<Failure, List<BranchWorkingDay>>> execute(
          BranchTimeFrameUseCaseInputs input) async =>
      _repository.createBranchTimeFrame(input.branchId, input.request);
}
