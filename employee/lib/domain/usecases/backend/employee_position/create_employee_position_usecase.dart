import 'package:dartz/dartz.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CreateEmployeePositionUseCase
    extends BaseUseCase<CreateEmployeePositionUseCaseInputs, EmployeePosition> {
  final BackendRepository _repository;

  CreateEmployeePositionUseCase(this._repository);
  @override
  Future<Either<Failure, EmployeePosition>> execute(
          CreateEmployeePositionUseCaseInputs input) async =>
      _repository.createEmployeePosition(input.request);
}

class CreateEmployeePositionUseCaseInputs {
  final UserRole role;
  final String positionInEnglish;
  final String positionInArabic;

  CreateEmployeePositionUseCaseInputs({
    required this.role,
    required this.positionInEnglish,
    required this.positionInArabic,
  });

  EmployeePositionRequest get request => EmployeePositionRequest(
        role,
        positionInEnglish,
        positionInArabic,
      );
}
