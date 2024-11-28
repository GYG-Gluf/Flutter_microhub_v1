import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class UpdateSharableOfferUseCase extends BaseUseCase<UpdateSharableOfferUseCaseInputs, Offer> {
  final BackendRepository _repository;

  UpdateSharableOfferUseCase(this._repository);
  @override
  Future<Either<Failure, Offer>> execute(
          UpdateSharableOfferUseCaseInputs input) async =>
      _repository.updateSharableOffer(input.id, input.request);
}

class UpdateSharableOfferUseCaseInputs {
  final String id;
  final String offerName;
  final DateTime startDateTime;
  final DateTime endDateTime;
  final double discountPercentage;
  final List<String> serviceIds;
  final List<String> branchIds;

  UpdateSharableOfferUseCaseInputs({
    required this.id,
    required this.offerName,
    required this.startDateTime,
    required this.endDateTime,
    required this.discountPercentage,
    required this.serviceIds,
    required this.branchIds,
  });

  OfferRequest get request => OfferRequest(
        offerName,
        startDateTime,
        endDateTime,
        discountPercentage,
        serviceIds,
        branchIds,
      );
}
