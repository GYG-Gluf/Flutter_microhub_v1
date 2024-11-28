import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class UpdateOfferActiveUseCase
    extends BaseUseCase<UpdateOfferActiveUseCaseInputs, void> {
  final BackendRepository _repository;

  UpdateOfferActiveUseCase(this._repository);
  @override
  Future<Either<Failure, void>> execute(
          UpdateOfferActiveUseCaseInputs input) async =>
      _repository.updateOfferActive(input.id, input.active);
}

class UpdateOfferActiveUseCaseInputs {
  final String id;
  final bool active;

  UpdateOfferActiveUseCaseInputs({required this.id, required this.active});
}
