import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';
import 'orders_usecase.dart';

class ArtistOrdersUseCase extends BaseUseCase<ArtistOrdersUseCaseInputs,
    PaginationResult<ReservationOrder>> {
  final BackendRepository _repository;

  ArtistOrdersUseCase(this._repository);
  @override
  Future<Either<Failure, PaginationResult<ReservationOrder>>> execute(
          ArtistOrdersUseCaseInputs input) async =>
      _repository.getArtistOrders(input.request);
}

class ArtistOrdersUseCaseInputs {
  final int page;
  final int limit;
  final String? branchId;
  final String? orderStatus;
  final String? paymentStatus;
  final DateTime? date;

  ArtistOrdersUseCaseInputs({
    required this.page,
    required this.limit,
    this.orderStatus,
    this.paymentStatus,
    this.branchId,
    this.date,
  });

  PaginationRequest get request => PaginationRequest(
        page: page,
        limit: limit,
        fromDate: date?.toString().substring(0, 10),
        toDate: date?.toString().substring(0, 10),
        branchId: branchId,
        // orderId: SortType.DESC.name,
        // sort: SortType.ASC,
        // sort: SortType.DESC,
        orderStatus: orderStatus,
        paymentStatus: paymentStatus,
      );
}
