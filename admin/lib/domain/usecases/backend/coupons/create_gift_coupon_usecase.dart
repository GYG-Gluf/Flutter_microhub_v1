import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CreateGiftCouponUseCase
    extends BaseUseCase<CreateGiftCouponUseCaseInputs, GiftCoupon> {
  final BackendRepository _repository;

  CreateGiftCouponUseCase(this._repository);
  @override
  Future<Either<Failure, GiftCoupon>> execute(
          CreateGiftCouponUseCaseInputs input) async =>
      _repository.createGiftCoupon(input.orderId, input.customerId);
}

class CreateGiftCouponUseCaseInputs {
  final String orderId;
  final String customerId;

  CreateGiftCouponUseCaseInputs(
      {required this.orderId, required this.customerId});
}
