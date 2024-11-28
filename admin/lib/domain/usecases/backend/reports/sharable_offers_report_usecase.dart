import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class SharableOffersReportUseCase extends BaseUseCase<void, List<SharableOfferReport>> {
  final BackendRepository _repository;

  SharableOffersReportUseCase(this._repository);
  /* ---------------------------- Input -> Offer Id --------------------------- */
  @override
  Future<Either<Failure, List<SharableOfferReport>>> execute(void input) async =>
      _repository.sharableOfferReport();
}
