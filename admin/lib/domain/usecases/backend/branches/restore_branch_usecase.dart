import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class RestoreBranchUseCase {
  final BackendRepository _repository;
  RestoreBranchUseCase(this._repository);
  Future<Either<Failure, Branch>> execute(String id) =>
      _repository.restoreBranch(id);
}
