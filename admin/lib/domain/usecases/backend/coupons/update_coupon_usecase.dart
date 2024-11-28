import 'package:dartz/dartz.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class UpdateCouponUseCase
    extends BaseUseCase<UpdateCouponUseCaseInputs, GiftCoupon> {
  final BackendRepository _repository;

  UpdateCouponUseCase(this._repository);
  @override
  Future<Either<Failure, GiftCoupon>> execute(
          UpdateCouponUseCaseInputs input) async =>
      _repository.updateCouponServices(input.id, input.serviceTaken);
}

class UpdateCouponUseCaseInputs {
  final String id;
  final List<String> serviceTaken;

  UpdateCouponUseCaseInputs({required this.id, required this.serviceTaken});
}
