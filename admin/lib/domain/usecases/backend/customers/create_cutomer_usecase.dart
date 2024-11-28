import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CreateCustomerUseCase
    extends BaseUseCase<CreateCustomerUseCaseInputs, Customer> {
  final BackendRepository _repository;

  CreateCustomerUseCase(this._repository);
  @override
  Future<Either<Failure, Customer>> execute(
          CreateCustomerUseCaseInputs input) async =>
      _repository.createCustomer(input.request);
}

class CreateCustomerUseCaseInputs {
  final String countryCode;
  final String phoneNumber;
  final String fullName;
  final DateTime dateOfBirth;

  CreateCustomerUseCaseInputs({
    required this.countryCode,
    required this.phoneNumber,
    required this.fullName,
    required this.dateOfBirth,
  });

  CutomerRequest get request => CutomerRequest(
        countryCode,
        phoneNumber,
        fullName,
        dateOfBirth.toString(),
      );
}
