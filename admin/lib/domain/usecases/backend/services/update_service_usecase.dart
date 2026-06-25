import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class UpdateServiceUseCase
    extends BaseUseCase<UpdateServiceUseCaseInputs, SystemService> {
  final BackendRepository _repository;

  UpdateServiceUseCase(this._repository);
  @override
  Future<Either<Failure, SystemService>> execute(
          UpdateServiceUseCaseInputs input) async =>
      _repository.updateService(input.id, input.request, input.image);
}

class UpdateServiceUseCaseInputs {
  final String id;
  final String arabicName;
  final String englishName;
  final int durationMins;
  final int rootoshNumber;
  final int monthsToExpire;
  final double price;
  final dynamic image;

  UpdateServiceUseCaseInputs({
    required this.id,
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
