import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class HomeAnalysisUseCase extends BaseUseCase<void, HomeAnalysis> {
  final BackendRepository _repository;

  HomeAnalysisUseCase(this._repository);
  @override
  Future<Either<Failure, HomeAnalysis>> execute(void input) async =>
      _repository.getHomeAnalysis();
}
