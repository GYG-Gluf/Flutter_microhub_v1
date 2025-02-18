import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ServicesReportsUseCase extends BaseUseCase<PaginationRequest, PaginationResult<ServicesReport>> {
  final BackendRepository _repository;

  ServicesReportsUseCase(this._repository);
  @override

  Future<Either<Failure, PaginationResult<ServicesReport>>> 
  execute(PaginationRequest input) async =>
      _repository.getServicesReportEmployee(
        input,
      );
}
