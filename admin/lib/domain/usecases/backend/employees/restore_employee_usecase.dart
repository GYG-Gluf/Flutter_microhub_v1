import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class RestoreEmployeeUseCase {
  final BackendRepository _repository;
  RestoreEmployeeUseCase(this._repository);
  Future<Either<Failure, Employee>> execute(String id) =>
      _repository.restoreEmployee(id);
}
