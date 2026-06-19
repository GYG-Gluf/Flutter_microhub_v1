import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ChangeOrderDateTime extends BaseUseCase<ChangeOrderDateTimeInputs, void> {
  final BackendRepository _repository;

  ChangeOrderDateTime(this._repository);
  @override
  Future<Either<Failure, void>> execute(
          ChangeOrderDateTimeInputs input) async =>
      _repository.changeReservationTime(input.reservationId, input.dateTime);
}

class ChangeOrderDateTimeInputs {
  final String reservationId;
  final String dateTime;

  ChangeOrderDateTimeInputs({
    required this.reservationId,
    required this.dateTime,
  });
}
