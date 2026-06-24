import 'package:dartz/dartz.dart';
import 'package:easybook/app/extensions.dart';
import 'package:flutter/material.dart';

import '../../../../data/local/system_lookup.dart';
import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class GetBranchTimeFramesUseCase
    extends BaseUseCase<String, List<BranchWorkingDay>> {
  final BackendRepository _repository;

  GetBranchTimeFramesUseCase(this._repository);
  
  @override
  Future<Either<Failure, List<BranchWorkingDay>>> execute(String input) async =>
      _repository.getBranchTimeFrame(input);
}

class BranchDayFrameUseCaseInputs {
  final String branchId;
  final WeekDay dayOfWeek;
  final List<String> workingHours;
  String timeZoneName;

  BranchDayFrameUseCaseInputs({
    required this.branchId,
    required this.dayOfWeek,
    required this.workingHours,
    required this.timeZoneName,
  });

  BranchTimeFrameRequest get request {
    String cleanedZone = timeZoneName;
    if (cleanedZone.contains('TimezoneInfo')) {
      cleanedZone = cleanedZone.replaceAll('TimezoneInfo(', '').split(',').first.trim();
    }
    
    return BranchTimeFrameRequest(
      dayOfWeek.enFullName,
      workingHours,
      cleanedZone,
    );
  }
}

class BranchTimeFrameUseCaseInputs {
  final String branchId;
  final List<BranchDayFrameUseCaseInputs> timeFrames;

  BranchTimeFrameUseCaseInputs({
    required this.branchId,
    required this.timeFrames,
  });

  List<BranchTimeFrameRequest> get request =>
      timeFrames.map((item) => item.request).toList();
}