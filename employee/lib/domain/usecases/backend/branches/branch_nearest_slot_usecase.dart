import 'package:dartz/dartz.dart';
import 'package:easybook/data/local/system_lookup.dart';
import 'package:flutter/material.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';
import 'branch_time_frames_usecase.dart';

class BranchNearestSlotUseCase
    extends BaseUseCase<BranchNearestSlotUseCaseInputs, TimeSlot> {
  final BackendRepository _repository;

  BranchNearestSlotUseCase(this._repository);
  @override
  Future<Either<Failure, TimeSlot>> execute(
          BranchNearestSlotUseCaseInputs input) async =>
      _repository.branchNearestTimeSlot(
        input.branchId,
        input.services.map((item) => item.id).toList(),
        input.rootosh.map((item) => item.id).toList(),
      );
}

class BranchNearestSlotUseCaseInputs {
  final String branchId;
  final List<SystemService> services;
  final List<Rootosh> rootosh;

  BranchNearestSlotUseCaseInputs({
    required this.branchId,
    required this.services,
    required this.rootosh,
  });
}
