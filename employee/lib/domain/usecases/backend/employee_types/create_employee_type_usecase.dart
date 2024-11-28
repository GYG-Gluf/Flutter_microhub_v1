import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CreateEmployeeTypeUseCase
    extends BaseUseCase<CreateEmployeeTypeUseCaseInputs, EmployeeType> {
  final BackendRepository _repository;

  CreateEmployeeTypeUseCase(this._repository);
  @override
  Future<Either<Failure, EmployeeType>> execute(
          CreateEmployeeTypeUseCaseInputs input) async =>
      _repository.createEmployeeType(input.request);
}

class CreateEmployeeTypeUseCaseInputs {
  final String typeEnglish;
  final String typeArabic;

  CreateEmployeeTypeUseCaseInputs({
    required this.typeEnglish,
    required this.typeArabic,
  });

  EmployeeTypeRequest get request =>
      EmployeeTypeRequest(typeEnglish, typeArabic);
}
