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

class AddBranchTimeFrameUseCase
    extends BaseUseCase<BranchTimeFrameUseCaseInputs, List<BranchWorkingDay>> {
  final BackendRepository _repository;

  AddBranchTimeFrameUseCase(this._repository);
  @override
  Future<Either<Failure, List<BranchWorkingDay>>> execute(
          BranchTimeFrameUseCaseInputs input) async =>
      _repository.createBranchTimeFrame(input.branchId, input.request);
}
