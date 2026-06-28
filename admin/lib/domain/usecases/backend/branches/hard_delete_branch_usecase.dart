import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class HardDeleteBranchUseCase {
  final BackendRepository _repository;
  HardDeleteBranchUseCase(this._repository);
  Future<Either<Failure, void>> execute(String id) =>
      _repository.hardDeleteBranch(id);
}
