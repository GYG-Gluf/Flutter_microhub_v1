import 'package:dartz/dartz.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class TopArtistsUseCase
    extends BaseUseCase<TopArtistsUseCaseInputs, List<Employee>> {
  final BackendRepository _repository;

  TopArtistsUseCase(this._repository);
  @override
  Future<Either<Failure, List<Employee>>> execute(
          TopArtistsUseCaseInputs input) async =>
      _repository.getTopArtists(input.request);
}

class TopArtistsUseCaseInputs {
  final int? page;
  final int? limit;
  final String? sortBy;
  final String? branch;
  final String? employeeName;
  final SortType? order;
  final UserRole? role;
  final DateTime? fromDate;
  final DateTime? toDate;

  TopArtistsUseCaseInputs({
    this.page,
    this.limit,
    this.sortBy,
    this.branch,
    this.employeeName,
    this.order,
    this.role,
    this.fromDate,
    this.toDate,
  });

  PaginationRequest get request => PaginationRequest(
        page: page,
        limit: limit,
        sortBy: sortBy,
        order: order,
        employeeName: employeeName,
        branchId: branch,
        role: role?.name,
        // sort: SortType.DESC.name.toLowerCase(),
        fromDate: fromDate?.toString().substring(0, 10),
        toDate: toDate?.toString().substring(0, 10),
      );
}
