import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class HardDeleteServiceUseCase {
  final BackendRepository _repository;
  HardDeleteServiceUseCase(this._repository);
  Future<Either<Failure, void>> execute(String id) =>
      _repository.hardDeleteService(id);
}
