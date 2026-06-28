import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class GetDeletedServicesUseCase {
  final BackendRepository _repository;
  GetDeletedServicesUseCase(this._repository);
  Future<Either<Failure, List<SystemService>>> execute() =>
      _repository.getDeletedServices();
}
