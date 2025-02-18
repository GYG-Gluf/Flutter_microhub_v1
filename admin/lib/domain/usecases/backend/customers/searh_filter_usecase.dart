import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class SearchFilterUseCase
    extends BaseUseCase<SearchFilterUseCaseInputs, SearchFilter> {
  final BackendRepository _repository;

  SearchFilterUseCase(this._repository);
  @override
  Future<Either<Failure, SearchFilter>> execute(
          SearchFilterUseCaseInputs input) async =>
      _repository.searchFilter(input.request);
}

class SearchFilterUseCaseInputs {
  final int page;
  final int limit;
  final String? branch;
  final String? sortBy;
  final String? keyword;
  final SortType? order;

  SearchFilterUseCaseInputs({
    required this.page,
    required this.limit,
    this.branch,
    this.sortBy,
    this.keyword,
    this.order,
  });

  PaginationRequest get request => PaginationRequest(
        page: page,
        limit: limit,
        branchId: branch,
        sortBy: sortBy,
        order: order,
        keyword: keyword,
      );
}
