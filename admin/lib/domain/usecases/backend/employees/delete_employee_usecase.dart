import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class DeleteEmployeeUseCase {
  final BackendRepository _repository;

  DeleteEmployeeUseCase(this._repository);

  Future<Either<Failure, void>> execute(String id) async =>
      _repository.deleteEmployee(id);
}
