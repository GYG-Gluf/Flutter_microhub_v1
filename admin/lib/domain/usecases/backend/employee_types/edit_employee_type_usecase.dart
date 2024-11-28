import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class EditEmployeeTypeUseCase
    extends BaseUseCase<EditEmployeeTypeUseCaseInputs, EmployeeType> {
  final BackendRepository _repository;

  EditEmployeeTypeUseCase(this._repository);
  @override
  Future<Either<Failure, EmployeeType>> execute(
          EditEmployeeTypeUseCaseInputs input) async =>
      _repository.editEmployeeType(input.id, input.request);
}

class EditEmployeeTypeUseCaseInputs {
  final String id;
  final String enName;
  final String arName;

  EditEmployeeTypeUseCaseInputs({
    required this.id,
    required this.enName,
    required this.arName,
  });

  EmployeeTypeRequest get request => EmployeeTypeRequest(
        enName,
        arName,
      );
}
