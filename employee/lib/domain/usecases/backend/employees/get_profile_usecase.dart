import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class EmployeeProfileUseCase extends BaseUseCase<void, Employee> {
  final BackendRepository _repository;

  EmployeeProfileUseCase(this._repository);
  @override
  Future<Either<Failure, Employee>> execute(void input) async =>
      _repository.getProfile();
}
