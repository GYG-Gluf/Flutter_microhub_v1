import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ChangeOrderStatusUseCase
    extends BaseUseCase<ChangeOrderStatusUseCaseInputs, void> {
  final BackendRepository _repository;

  ChangeOrderStatusUseCase(this._repository);
  @override
  Future<Either<Failure, void>> execute(
          ChangeOrderStatusUseCaseInputs input) async =>
      _repository.changeOrderStatus(
        input.orderId,
        input.status.serverName,
        input.image,
      );
}

class ChangeOrderStatusUseCaseInputs {
  final String orderId;
  final OrderStatus status;
  final File? image;

  ChangeOrderStatusUseCaseInputs({
    required this.orderId,
    required this.status,
    this.image,
  });
}
