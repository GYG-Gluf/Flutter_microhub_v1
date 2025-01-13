import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CurrentEmployeeOrdersReportUseCase extends BaseUseCase<
    CurrentEmployeeOrderReportUseCaseInputs, List<EmployeeOrdersReport>> {
  final BackendRepository _repository;

  CurrentEmployeeOrdersReportUseCase(this._repository);
  @override
  Future<Either<Failure, List<EmployeeOrdersReport>>> execute(
          CurrentEmployeeOrderReportUseCaseInputs input) async =>
      _repository.getCurrentEmployeeOrdersreport(input.request);
}

class CurrentEmployeeOrderReportUseCaseInputs {
  final String? branchId;
  final String? employeeId;
  final DateTime? fromDate;
  final DateTime? toDate;

  CurrentEmployeeOrderReportUseCaseInputs({
    this.branchId,
    this.employeeId,
    this.fromDate,
    this.toDate,
  });

  PaginationRequest get request => PaginationRequest(
        branchId: branchId,
        employeeId: employeeId,
        fromDate: fromDate?.toString().substring(0, 10),
        toDate: toDate?.toString().substring(0, 10),
      );
}
