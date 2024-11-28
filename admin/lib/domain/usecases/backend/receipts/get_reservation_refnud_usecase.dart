import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ReservationRefundReceiptUseCase extends BaseUseCase<String, List<OrderReceipt>> {
  final BackendRepository _repository;

  ReservationRefundReceiptUseCase(this._repository);
  @override
  Future<Either<Failure, List<OrderReceipt>>> execute(String input) async =>
      _repository.getReservationRefundReceipt(input);
}

