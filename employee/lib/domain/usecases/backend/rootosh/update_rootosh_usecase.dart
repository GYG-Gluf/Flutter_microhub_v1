import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class UpdateRootoshUseCase
    extends BaseUseCase<UpdateRootoshUseCaseInputs, Rootosh> {
  final BackendRepository _repository;

  UpdateRootoshUseCase(this._repository);
  @override
  Future<Either<Failure, Rootosh>> execute(
          UpdateRootoshUseCaseInputs input) async =>
      _repository.updateRootosh(input.id, input.request);
}

class UpdateRootoshUseCaseInputs {
  final String id;
  final String serviceId;
  final String arabicName;
  final String englishName;
  final String description;
  final int durationMins;
  final int monthsToExpire;

  UpdateRootoshUseCaseInputs({
    required this.id,
    required this.serviceId,
    required this.arabicName,
    required this.englishName,
    required this.description,
    required this.durationMins,
    required this.monthsToExpire,
  });

  RootoshRequest get request => RootoshRequest(
        serviceId,
        arabicName,
        englishName,
        description,
        durationMins,
        monthsToExpire,
      );
}
