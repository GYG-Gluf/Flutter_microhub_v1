import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class DeleteRootoshUseCase extends BaseUseCase<String, void> {
  final BackendRepository _repository;

  DeleteRootoshUseCase(this._repository);
  /* ---------------------------- Input -> Rootosh Id --------------------------- */
  @override
  Future<Either<Failure, void>> execute(String input) async =>
      _repository.deleteRootosh(input);
}
