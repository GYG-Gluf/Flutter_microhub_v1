import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ServiceRootoshUseCase extends BaseUseCase<String, List<Rootosh>> {
  final BackendRepository _repository;
  ServiceRootoshUseCase(this._repository);
  /* --------------------------- Input -> Service Id -------------------------- */
  @override
  Future<Either<Failure, List<Rootosh>>> execute(String input) async =>
      _repository.getServiceRootosh(input);
}
