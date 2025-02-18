import 'dart:io';

import '../../base_usecase.dart';
import 'package:dartz/dartz.dart';
import '../../../../app/app_enums.dart';
import '../../../repositories/backend_repository.dart';
import 'package:easybook/data/network/handlers/failure.dart';

class ChangeOrderPaymentStatusUseCase
    extends BaseUseCase<ChangeOrderPaymentStatusUseCaseInputs, void> {
  final BackendRepository _repository;

  ChangeOrderPaymentStatusUseCase(this._repository);
  @override
  Future<Either<Failure, void>> execute(
          ChangeOrderPaymentStatusUseCaseInputs input) async =>
      _repository.changeOrderPaymentStatus(
        input.orderId,
        input.status.serverName,
        input.paymentId,
        input.image,
      );
}

class ChangeOrderPaymentStatusUseCaseInputs {
  final String orderId;
  final String paymentId;
  final OrderPaymentStatus status;
  final File? image;
  ChangeOrderPaymentStatusUseCaseInputs({
    required this.orderId,
    required this.paymentId,
    required this.status,
    this.image,
  });
}
