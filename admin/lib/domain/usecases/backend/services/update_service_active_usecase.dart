import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class UpdateServiceActiveUseCaseInputs {
  final String id;
  final bool isActive;

  UpdateServiceActiveUseCaseInputs({required this.id, required this.isActive});
}

class UpdateServiceActiveUseCase {
  final BackendRepository _repository;

  UpdateServiceActiveUseCase(this._repository);

  Future<Either<Failure, void>> execute(
          UpdateServiceActiveUseCaseInputs input) async =>
      _repository.updateServiceActive(input.id, input.isActive);
}
