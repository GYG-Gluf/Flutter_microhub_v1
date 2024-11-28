import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class OrdersUseCase extends BaseUseCase<OrdersUseCaseInputs,
    PaginationResult<ReservationOrder>> {
  final BackendRepository _repository;

  OrdersUseCase(this._repository);
  @override
  Future<Either<Failure, PaginationResult<ReservationOrder>>> execute(
          OrdersUseCaseInputs input) async =>
      _repository.getOrders(input.request);
}

class OrdersUseCaseInputs {
  final int page;
  final int limit;
  final String? branchId;
  final DateTime? date;
  final DateTime? fromDate;
  final DateTime? toDate;
  final String? employeeName;
  final String? serviceId;
  final String? orderStatus;
  final String? paymentStatus;
  final String? customerId;

  OrdersUseCaseInputs({
    required this.page,
    required this.limit,
    this.branchId,
    this.date,
    this.fromDate,
    this.toDate,
    this.employeeName,
    this.serviceId,
    this.orderStatus,
    this.paymentStatus,
    this.customerId,
  });

  PaginationRequest get request => PaginationRequest(
        page: page,
        limit: limit,
        dayDate: date?.toString().substring(0, 10),
        branchId: branchId,
        employeeName: employeeName,
        orderStatus: orderStatus,
        customerId: customerId,
        paymentStatus: paymentStatus,
        serviceId: serviceId,
        sort: SortType.DESC.name.toLowerCase(),
        fromDate: fromDate?.toString().substring(0, 10),
        toDate: toDate?.toString().substring(0, 10),
      );
}
