import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class AdminReportUseCase extends BaseUseCase<AdminReportUseCaseInputs,
    PaginationResult<AdminReport>> {
  final BackendRepository _repository;
  AdminReportUseCase(
    this._repository,
  );
  @override
  Future<Either<Failure, PaginationResult<AdminReport>>> execute(
          AdminReportUseCaseInputs input) async =>
      _repository.getAdminReport(
        input.request,
      );
}

class AdminReportUseCaseInputs {
  final int page;
  final int limit;
  final String? branch;
  final String? payment;
  final String? sort;
  final SortType? order;
  final DateTime? fromDate;
  final DateTime? toDate;
  final String? keyword;

  AdminReportUseCaseInputs({
    required this.page,
    required this.limit,
    this.branch,
    this.sort,
    this.payment,
    this.order,
    this.fromDate,
    this.toDate,
    this.keyword,
  });

  PaginationRequest get request => PaginationRequest(
        page: page,
        limit: limit,
        branch: branch,
        sortBy: sort,
        payment: payment,
        sort: order?.name,
        fromDate: fromDate?.toString().substring(0, 10),
        toDate: toDate?.toString().substring(0, 10),
        keyword: keyword,
      );
}
