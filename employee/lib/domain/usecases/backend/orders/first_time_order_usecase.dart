import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class FirstTimeOrderUseCase extends BaseUseCase<String, bool> {
  final BackendRepository _repository;

  FirstTimeOrderUseCase(this._repository);
  /* ---------------------------- Input -> Order Id --------------------------- */
  @override
  Future<Either<Failure, bool>> execute(String input) async =>
      _repository.firstTimeOrder(input);
}
