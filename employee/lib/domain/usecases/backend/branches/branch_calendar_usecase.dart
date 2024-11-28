import 'package:dartz/dartz.dart';
import 'package:easybook/data/local/system_lookup.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class BranchesCalendarUseCase extends BaseUseCase<BranchesCalendarUseCaseInputs,
    PaginationResult<ActiveTimeSlot>> {
  final BackendRepository _repository;

  BranchesCalendarUseCase(this._repository);
  @override
  Future<Either<Failure, PaginationResult<ActiveTimeSlot>>> execute(
          BranchesCalendarUseCaseInputs input) async =>
      _repository.getBranchCalender(input.request);
}

class BranchesCalendarUseCaseInputs {
  final String branchId;
  final DateTime fromDate;
  final DateTime toDate;

  BranchesCalendarUseCaseInputs({
    required this.branchId,
    required this.fromDate,
    required this.toDate,
  });

  PaginationRequest get request => PaginationRequest(
        branchId: branchId,
        fromDate: fromDate.toString(),
        toDate: toDate.toString(),
      );
}
