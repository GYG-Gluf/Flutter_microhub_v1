import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CreateOfferUseCase extends BaseUseCase<CreateOfferUseCaseInputs, Offer> {
  final BackendRepository _repository;

  CreateOfferUseCase(this._repository);
  @override
  Future<Either<Failure, Offer>> execute(
          CreateOfferUseCaseInputs input) async =>
      _repository.createOffer(input.request);
}

class CreateOfferUseCaseInputs {
  final String offerName;
  final DateTime startDateTime;
  final DateTime endDateTime;
  final double discountPercentage;
  final List<String> serviceIds;
  final List<String> branchIds;

  CreateOfferUseCaseInputs({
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
