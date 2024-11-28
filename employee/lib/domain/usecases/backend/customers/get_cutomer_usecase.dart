import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class GetCustomerUseCase extends BaseUseCase<String, Customer> {
  final BackendRepository _repository;

  GetCustomerUseCase(this._repository);
  @override
  Future<Either<Failure, Customer>> execute(String input) async =>
      _repository.getCustomer(input);
}
