import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class RefundOrderUseCase extends BaseUseCase<RefundOrderUseCaseInputs, ReservationOrder> {
  final BackendRepository _repository;

  RefundOrderUseCase(this._repository);
  @override
  Future<Either<Failure, ReservationOrder>> execute(RefundOrderUseCaseInputs input) async =>
      _repository.refundOrder(
        input.orderId,
        input.amount,
        input.reason,
        input.paymentMethodId,
        input.image,
      );
}

class RefundOrderUseCaseInputs {
  final String orderId;
  final String amount;
  final String reason;
  final String? paymentMethodId;
  final File? image;

  RefundOrderUseCaseInputs({
    required this.orderId,
    required this.amount,
    required this.reason,
    required this.paymentMethodId,
    this.image,
  });
}
