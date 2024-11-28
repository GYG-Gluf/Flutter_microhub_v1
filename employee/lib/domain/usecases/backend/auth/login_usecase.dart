import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class LoginUseCase extends BaseUseCase<LoginUseCaseInputs, AuthenticationResult> {
  final BackendRepository _repository;

  LoginUseCase(this._repository);
  @override
  Future<Either<Failure, AuthenticationResult>> execute(LoginUseCaseInputs input) async {
    return await _repository.login(input.request);
  }
}

class LoginUseCaseInputs {
  final String email;
  final String password;

  LoginUseCaseInputs(this.email, this.password);

  get request => LoginRequest(email, password);
}
