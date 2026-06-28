import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class GetDeletedBranchesUseCase {
  final BackendRepository _repository;
  GetDeletedBranchesUseCase(this._repository);
  Future<Either<Failure, List<Branch>>> execute() =>
      _repository.getDeletedBranches();
}
