import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class UpdateSharableOfferActiveUseCase
    extends BaseUseCase<UpdateSharableOfferActiveUseCaseInputs, void> {
  final BackendRepository _repository;

  UpdateSharableOfferActiveUseCase(this._repository);
  @override
  Future<Either<Failure, void>> execute(
          UpdateSharableOfferActiveUseCaseInputs input) async =>
      _repository.updateSharableOfferActive(input.id, input.active);
}

class UpdateSharableOfferActiveUseCaseInputs {
  final String id;
  final bool active;

  UpdateSharableOfferActiveUseCaseInputs({required this.id, required this.active});
}
