import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class UpdateBranchActiveUseCaseInputs {
  final String branchId;
  final bool isActive;

  UpdateBranchActiveUseCaseInputs({required this.branchId, required this.isActive});
}

class UpdateBranchActiveUseCase {
  final BackendRepository _repository;

  UpdateBranchActiveUseCase(this._repository);

  Future<Either<Failure, void>> execute(UpdateBranchActiveUseCaseInputs input) async {
    return await _repository.updateBranchActive(input.branchId, input.isActive);
  }
}