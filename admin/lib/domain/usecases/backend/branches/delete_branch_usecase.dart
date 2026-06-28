import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class DeleteBranchUseCase {
  final BackendRepository _repository;

  DeleteBranchUseCase(this._repository);

  Future<Either<Failure, void>> execute(String input) async {
    return await _repository.deleteBranch(input);
  }
}