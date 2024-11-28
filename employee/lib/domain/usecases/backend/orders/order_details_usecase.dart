import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class OrderDetailsUseCase extends BaseUseCase<String, ReservationOrder> {
  final BackendRepository _repository;

  OrderDetailsUseCase(this._repository);
  /* ---------------------------- Input -> Order Id --------------------------- */
  @override
  Future<Either<Failure, ReservationOrder>> execute(String input) async =>
      _repository.getOrder(input);
}
