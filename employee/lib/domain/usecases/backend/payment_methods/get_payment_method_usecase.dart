import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class PaymentMethodsUseCase extends BaseUseCase<void, List<PaymentMethod>> {
  final BackendRepository _repository;

  PaymentMethodsUseCase(this._repository);
  @override
  Future<Either<Failure, List<PaymentMethod>>> execute(void input) async =>
      _repository.getPaymentMethods();
}
