import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class UpdateEmployeeUseCase
    extends BaseUseCase<UpdateEmployeeUseCaseInputs, Employee> {
  final BackendRepository _repository;

  UpdateEmployeeUseCase(this._repository);
  @override
  Future<Either<Failure, Employee>> execute(
          UpdateEmployeeUseCaseInputs input) async =>
      _repository.updateEmployee(input.id, input.request, input.image);
}

class UpdateEmployeeUseCaseInputs {
  final String id;
  final String arabicName;
  final String englishName;
  final String branch;
  final String position;
  final String employeeType;
  final String email;
  final int workingHours;
  final String countryCode;
  final String phoneNumber;
  final String password;
  final dynamic image; // التعديل هنا: تم تغيير File إلى dynamic

  UpdateEmployeeUseCaseInputs({
    required this.id,
    required this.arabicName,
    required this.englishName,
    required this.branch,
    required this.position,
    required this.employeeType,
    required this.email,
    required this.workingHours,
    required this.countryCode,
    required this.phoneNumber,
    required this.password,
    required this.image,
  });

  EmployeeRequest get request => EmployeeRequest(
        arabicName,
        englishName,
        branch,
        position,
        employeeType,
        email,
        countryCode,
        phoneNumber,
        password,
        "t",
        workingHours,
      );
}