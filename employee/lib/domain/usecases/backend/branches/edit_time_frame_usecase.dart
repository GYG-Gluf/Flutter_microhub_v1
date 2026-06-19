import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';
import 'branch_time_frames_usecase.dart';

class EditBranchTimeFrameUseCase
    extends BaseUseCase<BranchDayFrameUseCaseInputs, void> {
  final BackendRepository _repository;

  EditBranchTimeFrameUseCase(this._repository);
  @override
  Future<Either<Failure, void>> execute(
          BranchDayFrameUseCaseInputs input) async =>
      _repository.editBranchTimeFrame(input.branchId, input.request);
}
