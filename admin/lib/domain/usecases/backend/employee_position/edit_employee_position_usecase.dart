import 'package:dartz/dartz.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class EditEmployeePositionUseCase
    extends BaseUseCase<EditEmployeePositionUseCaseInputs, EmployeePosition> {
  final BackendRepository _repository;

  EditEmployeePositionUseCase(this._repository);
  @override
  Future<Either<Failure, EmployeePosition>> execute(
          EditEmployeePositionUseCaseInputs input) async =>
      _repository.editEmployeePosition(input.id, input.request);
}

class EditEmployeePositionUseCaseInputs {
  final UserRole role;
  final String id;
  final String positionInEnglish;
  final String positionInArabic;

  EditEmployeePositionUseCaseInputs(
      {required this.id,
      required this.role,
      required this.positionInEnglish,
      required this.positionInArabic});

  EmployeePositionRequest get request => EmployeePositionRequest(
        role,
        positionInEnglish,
        positionInArabic,
      );
}
