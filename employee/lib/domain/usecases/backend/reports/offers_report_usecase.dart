import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class OffersReportUseCase extends BaseUseCase<void, List<OfferReport>> {
  final BackendRepository _repository;

  OffersReportUseCase(this._repository);
  /* ---------------------------- Input -> Offer Id --------------------------- */
  @override
  Future<Either<Failure, List<OfferReport>>> execute(void input) async =>
      _repository.offerReport();
}
