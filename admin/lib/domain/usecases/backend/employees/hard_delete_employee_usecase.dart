import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class HardDeleteEmployeeUseCase {
  final BackendRepository _repository;
  HardDeleteEmployeeUseCase(this._repository);
  Future<Either<Failure, void>> execute(String id) =>
      _repository.hardDeleteEmployee(id);
}
