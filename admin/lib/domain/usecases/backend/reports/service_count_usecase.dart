import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ServiceCountUseCase extends BaseUseCase<ServiceCountUseCaseInputs, int> {
  final BackendRepository _repository;

  ServiceCountUseCase(this._repository);
  @override
  Future<Either<Failure, int>> execute(ServiceCountUseCaseInputs input) async =>
      _repository.getServicesCount(input.request);
}

class ServiceCountUseCaseInputs {
  final String? branchId;

  ServiceCountUseCaseInputs({this.branchId});

  PaginationRequest get request => PaginationRequest(branchId: branchId);
}
