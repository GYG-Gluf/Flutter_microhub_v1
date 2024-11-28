import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ActiveSharableOffersUseCase extends BaseUseCase<String, List<Offer>> {
  final BackendRepository _repository;

  ActiveSharableOffersUseCase(this._repository);

  /* -------------------------------------------------------------------------- */
  /*                             Input -> Branch ID                             */
  /* -------------------------------------------------------------------------- */
  @override
  Future<Either<Failure, List<Offer>>> execute(String input) async =>
      _repository.getActiveSharableOffers(input);
}
