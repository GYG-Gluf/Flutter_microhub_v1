import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class BranchesReportUseCase
    extends BaseUseCase<BranchesReportUseCaseInputs, List<BranchReport>> {
  final BackendRepository _repository;

  BranchesReportUseCase(this._repository);
  @override
  Future<Either<Failure, List<BranchReport>>> execute(
          BranchesReportUseCaseInputs input) async =>
      _repository.branchsReport(input.request);
}

class BranchesReportUseCaseInputs {
  final String? branchId;
  final DateTime? fromDate;
  final DateTime? toDate;

  BranchesReportUseCaseInputs({
    this.branchId,
    this.fromDate,
    this.toDate,
  });

  PaginationRequest get request => PaginationRequest(
        branchId: branchId,
        fromDate: fromDate?.toString().substring(0, 10),
        toDate: toDate?.toString().substring(0, 10),
      );
}
