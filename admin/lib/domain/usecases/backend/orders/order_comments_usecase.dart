import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class OrderCommentUseCase extends BaseUseCase<String, OrderComment> {
  final BackendRepository _repository;

  OrderCommentUseCase(this._repository);
  /* ---------------------------- Input -> Order Id --------------------------- */
  @override
  Future<Either<Failure, OrderComment>> execute(String input) async =>
      _repository.getOrderComment(input);
}
