import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class DeletePaymentMethodUseCase extends BaseUseCase<String, void> {
  final BackendRepository _repository;

  DeletePaymentMethodUseCase(this._repository);
  /* ---------------------------- Input -> Position Id --------------------------- */
  @override
  Future<Either<Failure, void>> execute(String input) async =>
      _repository.deletePaymentMethod(input);
}
