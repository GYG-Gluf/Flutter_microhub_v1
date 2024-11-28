import 'package:dartz/dartz.dart';


import '../../../../app/app_enums.dart';
import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class RegisterUseCase extends BaseUseCase<RegisterUseCaseInputs, String> {
  final BackendRepository _repository;

  RegisterUseCase(this._repository);
  @override
  Future<Either<Failure, String>> execute(RegisterUseCaseInputs input) async {
    return await _repository.signup(input.request);
  }
}

class RegisterUseCaseInputs {
  final String username;
  final String email;
  final String phone;
  final String password;
  final UserRole role;

  RegisterUseCaseInputs({
    required this.username,
    required this.email,
    required this.phone,
    required this.password,
    required this.role,
  });

  get request => RegisterRequest(username, email, phone, password, role.name);
}
