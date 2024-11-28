import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class BranchsCountUseCase extends BaseUseCase<BranchsCountUseCaseInputs, int> {
  final BackendRepository _repository;

  BranchsCountUseCase(this._repository);
  @override
  Future<Either<Failure, int>> execute(BranchsCountUseCaseInputs input) async =>
      _repository.getBranchsCount(input.request);
}

class BranchsCountUseCaseInputs {
  PaginationRequest get request => PaginationRequest();
}
