import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class OrderReviewUseCase extends BaseUseCase<String, List<Review>> {
  final BackendRepository _repository;

  OrderReviewUseCase(this._repository);
  /* ---------------------------- Input -> Order Id --------------------------- */
  @override
  Future<Either<Failure, List<Review>>> execute(String input) async =>
      _repository.orderReview(input);
}
