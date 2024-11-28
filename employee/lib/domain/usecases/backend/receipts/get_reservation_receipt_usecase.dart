import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ReservationReceiptUseCase extends BaseUseCase<String, OrderReceipt> {
  final BackendRepository _repository;

  ReservationReceiptUseCase(this._repository);
  @override
  Future<Either<Failure, OrderReceipt>> execute(String input) async =>
      _repository.getReservationReceipt(input);
}
