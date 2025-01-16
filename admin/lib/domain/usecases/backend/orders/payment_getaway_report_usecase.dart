import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class PaymentGetawayReportUseCase
    extends BaseUseCase<dynamic, UnPaginationResult<PaymentGetawayReport>> {
  final BackendRepository _repository;

  PaymentGetawayReportUseCase(this._repository);
  @override
  Future<Either<Failure, UnPaginationResult<PaymentGetawayReport>>> execute(
          dynamic) async =>
      _repository.getPaymentGetawayReport();
}
