import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class VerifyOtpUseCase extends BaseUseCase<VerifyOtpUseCaseInputs, void> {
  final BackendRepository _repository;

  VerifyOtpUseCase(this._repository);
  @override
  Future<Either<Failure, void>> execute(VerifyOtpUseCaseInputs input) async {
    return await _repository.verifyOtp(input.token, input.otp);
  }
}

class VerifyOtpUseCaseInputs {
  final String token;
  final String otp;

  VerifyOtpUseCaseInputs(this.token, this.otp);


}
