import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/domain/repositories/backend_repository.dart';

class UpdateEmployeeActiveUseCaseInputs {
  final String id;
  final bool isActive;

  UpdateEmployeeActiveUseCaseInputs({required this.id, required this.isActive});
}

class UpdateEmployeeActiveUseCase {
  final BackendRepository _repository;

  UpdateEmployeeActiveUseCase(this._repository);

  Future<Either<Failure, void>> execute(
          UpdateEmployeeActiveUseCaseInputs input) async =>
      _repository.updateEmployeeActive(input.id, input.isActive);
}
