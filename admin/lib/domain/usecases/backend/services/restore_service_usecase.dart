import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class RestoreServiceUseCase {
  final BackendRepository _repository;
  RestoreServiceUseCase(this._repository);
  Future<Either<Failure, SystemService>> execute(String id) =>
      _repository.restoreService(id);
}
