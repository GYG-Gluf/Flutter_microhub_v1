import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class AssignOrderUseCase extends BaseUseCase<AssignOrderUseCaseInputs, void> {
  final BackendRepository _repository;

  AssignOrderUseCase(this._repository);
  @override
  Future<Either<Failure, void>> execute(AssignOrderUseCaseInputs input) async =>
      _repository.assignOrder(input.orderId, input.artistId);
}

class AssignOrderUseCaseInputs {
  final String orderId;
  final String artistId;

  AssignOrderUseCaseInputs({
    required this.orderId,
    required this.artistId,
  });
}
