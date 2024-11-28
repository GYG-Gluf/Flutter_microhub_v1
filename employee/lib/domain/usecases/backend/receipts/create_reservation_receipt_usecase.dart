import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CreateReservationReceiptUseCase
    extends BaseUseCase<ReservationReceiptUseCaseInputs, OrderReceipt> {
  final BackendRepository _repository;

  CreateReservationReceiptUseCase(this._repository);
  @override
  Future<Either<Failure, OrderReceipt>> execute(
          ReservationReceiptUseCaseInputs input) async =>
      _repository.createReservationReceipt(input.reservationId, input.message);
}

class ReservationReceiptUseCaseInputs {
  final String reservationId;
  final String message;

  ReservationReceiptUseCaseInputs(this.reservationId, this.message);
}
