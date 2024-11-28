import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CreatePaymentMethodUseCase
    extends BaseUseCase<CreatePaymentMethodUseCaseInputs, PaymentMethod> {
  final BackendRepository _repository;

  CreatePaymentMethodUseCase(this._repository);
  @override
  Future<Either<Failure, PaymentMethod>> execute(
          CreatePaymentMethodUseCaseInputs input) async =>
      _repository.createPaymentMethod(input.request, input.image);
}

class CreatePaymentMethodUseCaseInputs {
  final String enName;
  final String arName;
  final File image;

  CreatePaymentMethodUseCaseInputs({
    required this.enName,
    required this.arName,
    required this.image,
  });

  PaymentMethodRequest get request => PaymentMethodRequest(enName, arName);
}
