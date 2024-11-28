import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class OrdersReportUseCase
    extends BaseUseCase<OrdersReportUseCaseInputs, Report> {
  final BackendRepository _repository;

  OrdersReportUseCase(this._repository);
  @override
  Future<Either<Failure, Report>> execute(
          OrdersReportUseCaseInputs input) async =>
      _repository.getOrdersReport(input.request);
}

class OrdersReportUseCaseInputs {
  final String? branchId;
  final String? employeeId;
  final DateTime? fromDate;
  final DateTime? toDate;

  OrdersReportUseCaseInputs({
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
