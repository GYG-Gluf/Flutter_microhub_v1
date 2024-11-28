import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class EditPaymentMethodUseCase
    extends BaseUseCase<EditPaymentMethodUseCaseInputs, PaymentMethod> {
  final BackendRepository _repository;

  EditPaymentMethodUseCase(this._repository);
  @override
  Future<Either<Failure, PaymentMethod>> execute(
          EditPaymentMethodUseCaseInputs input) async =>
      _repository.editPaymentMethod(input.id, input.request, input.image);
}

class EditPaymentMethodUseCaseInputs {
  final String id;
  final String enName;
  final String arName;
  final File? image;

  EditPaymentMethodUseCaseInputs({
    required this.id,
    required this.enName,
    required this.arName,
    this.image,
  });

  PaymentMethodRequest get request => PaymentMethodRequest(
        enName,
        arName,
      );
}
