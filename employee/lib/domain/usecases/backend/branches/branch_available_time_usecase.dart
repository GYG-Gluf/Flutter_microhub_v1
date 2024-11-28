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

class BranchAvailableTimeSlotsUseCase
    extends BaseUseCase<BranchAvailableTimeInputs, List<TimeSlot>> {
  final BackendRepository _repository;

  BranchAvailableTimeSlotsUseCase(this._repository);
  @override
  Future<Either<Failure, List<TimeSlot>>> execute(
          BranchAvailableTimeInputs input) async =>
      _repository.branchAvailableTime(
          input.branchId, input.duration, input.date);
}

class BranchAvailableTimeInputs {
  final String branchId;
  final int duration;
  final DateTime date;

  BranchAvailableTimeInputs(
      {required this.branchId, required this.duration, required this.date});
}
