import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ResetPasswordUseCase extends BaseUseCase<ResetPasswordUseCaseInputs, void> {
  final BackendRepository _repository;

  ResetPasswordUseCase(this._repository);
  @override
  Future<Either<Failure, void>> execute(ResetPasswordUseCaseInputs input) async {
    return await _repository.resetPassword(input.token, input.newPassword);
  }
}

class ResetPasswordUseCaseInputs {
  final String token;
  final String newPassword;

  ResetPasswordUseCaseInputs(this.token, this.newPassword);


}
