import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ServicesReportUseCase extends BaseUseCase<void, SystemServicesReport> {
  final BackendRepository _repository;

  ServicesReportUseCase(this._repository);
  @override
  Future<Either<Failure, SystemServicesReport>> execute(void input) async =>
      _repository.getSerivcesReport();
}
