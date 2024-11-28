import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CreateServiceUseCase
    extends BaseUseCase<CreateServiceUseCaseInputs, SystemService> {
  final BackendRepository _repository;

  CreateServiceUseCase(this._repository);
  @override
  Future<Either<Failure, SystemService>> execute(
          CreateServiceUseCaseInputs input) async =>
      _repository.createService(input.request, input.image);
}

class CreateServiceUseCaseInputs {
  final String arabicName;
  final String englishName;
  final int durationMins;
  final int rootoshNumber;
  final int monthsToExpire;
  final double price;
  final File image;

  CreateServiceUseCaseInputs({
    required this.arabicName,
    required this.englishName,
    required this.durationMins,
    required this.rootoshNumber,
    required this.monthsToExpire,
    required this.price,
    required this.image,
  });

  ServiceRequest get request => ServiceRequest(
        arabicName,
        englishName,
        durationMins,
        rootoshNumber,
        monthsToExpire,
        price,
      );
}
