import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import 'package:easybook/data/network/request/backend/requests.dart';

import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class PaymentGetawayReportUseCase extends BaseUseCase<
    PaymentGetawayUseCaseInputs, UnPaginationResult<PaymentGetawayReport>> {
  final BackendRepository _repository;

  PaymentGetawayReportUseCase(this._repository);
  @override
  Future<Either<Failure, UnPaginationResult<PaymentGetawayReport>>> execute(
          PaymentGetawayUseCaseInputs input) async =>
      _repository.getPaymentGetawayReport(input.request);
}

class PaymentGetawayUseCaseInputs {
  final String? branch;

  final DateTime? fromDate;
  final DateTime? toDate;
  final String? keyword;

  PaymentGetawayUseCaseInputs({
    this.branch,
    this.fromDate,
    this.toDate,
    this.keyword,
  });

  PaginationRequest get request => PaginationRequest(
        branch: branch,
        fromDate: fromDate?.toString().substring(0, 10),
        toDate: toDate?.toString().substring(0, 10),
        keyword: keyword,
      );
}
