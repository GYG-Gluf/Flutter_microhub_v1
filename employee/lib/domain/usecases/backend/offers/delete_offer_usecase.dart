import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class DeleteOfferUseCase extends BaseUseCase<String, void> {
  final BackendRepository _repository;

  DeleteOfferUseCase(this._repository);
  /* ---------------------------- Input -> Offer Id --------------------------- */
  @override
  Future<Either<Failure, void>> execute(String input) async =>
      _repository.deleteOffer(input);
}
