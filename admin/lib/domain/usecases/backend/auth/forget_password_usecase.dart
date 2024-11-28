import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ForgetPasswordUseCase extends BaseUseCase<String, String> {
  final BackendRepository _repository;

  ForgetPasswordUseCase(this._repository);
  @override
  /* ----------------------------- Input -> Email ----------------------------- */
  Future<Either<Failure, String>> execute(String input) async {
    return await _repository.forgetPassword(input);
  }
}
