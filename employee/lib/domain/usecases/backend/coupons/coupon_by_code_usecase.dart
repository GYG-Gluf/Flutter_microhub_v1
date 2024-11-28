import 'package:dartz/dartz.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CouponByCodeUseCase extends BaseUseCase<String, GiftCoupon> {
  final BackendRepository _repository;

  CouponByCodeUseCase(this._repository);
  @override
  Future<Either<Failure, GiftCoupon>> execute(String input) async =>
      _repository.getCouponByCode(input);
}
