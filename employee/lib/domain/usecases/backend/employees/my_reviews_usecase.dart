import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class MyReviewsUseCase
    extends BaseUseCase<MyReviewsUseCaseInputs, PaginationResult<Review>> {
  final BackendRepository _repository;

  MyReviewsUseCase(this._repository);
  @override
  Future<Either<Failure, PaginationResult<Review>>> execute(
          MyReviewsUseCaseInputs input) async =>
      _repository.getMyReviews(input.request);
}

class MyReviewsUseCaseInputs {
  final int page;
  final int limit;
  final String? branch;
  final String? sortBy;
  final SortType? order;
  final DateTime? fromDate;
  final DateTime? toDate;

  MyReviewsUseCaseInputs({
    required this.page,
    required this.limit,
    this.branch,
    this.sortBy,
    this.order,
    this.fromDate,
    this.toDate,
  });

  PaginationRequest get request => PaginationRequest(
        page: page,
        limit: limit,
        branchId: branch,
        sortBy: sortBy,
        sort: order?.name,
        fromDate: fromDate?.toString().substring(0, 10),
        toDate: toDate?.toString().substring(0, 10),
      );
}
