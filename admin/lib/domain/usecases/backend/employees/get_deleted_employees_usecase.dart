import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class GetDeletedEmployeesUseCase {
  final BackendRepository _repository;
  GetDeletedEmployeesUseCase(this._repository);
  Future<Either<Failure, List<Employee>>> execute() =>
      _repository.getDeletedEmployees();
}
