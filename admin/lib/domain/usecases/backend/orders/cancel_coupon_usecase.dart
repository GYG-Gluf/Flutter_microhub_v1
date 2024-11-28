import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CancelCouponUseCase extends BaseUseCase<String, void> {
  final BackendRepository _repository;

  CancelCouponUseCase(this._repository);
  @override
  Future<Either<Failure, void>> execute(String input) async =>
      _repository.cancelCoupon(input);
}
