import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ChangeRootoshOrderTimeUseCase extends BaseUseCase<ChangeRootoshOrderTimeInputs, void> {
  final BackendRepository _repository;

  ChangeRootoshOrderTimeUseCase(this._repository);
  @override
  Future<Either<Failure, void>> execute(ChangeRootoshOrderTimeInputs input) async =>
      _repository.changeRootoshReservationTime(input.reservationId, input.dateTime);
}

class ChangeRootoshOrderTimeInputs {
  final String reservationId;
  final String dateTime;

  ChangeRootoshOrderTimeInputs({
    required this.reservationId,
    required this.dateTime,
  });
}
