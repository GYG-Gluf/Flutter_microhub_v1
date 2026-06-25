import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class EditBranchUseCase
    extends BaseUseCase<EditBranchUseCaseInputs, Branch> {
  final BackendRepository _repository;

  EditBranchUseCase(this._repository);
  @override
  Future<Either<Failure, Branch>> execute(
          EditBranchUseCaseInputs input) async =>
      _repository.editBranch(input.id, input.request, input.image);
}

class EditBranchUseCaseInputs {
  final String id;
  final String name;
  final String location;
  final dynamic image;

  EditBranchUseCaseInputs({
    required this.id,
    required this.name,
    required this.location,
    required this.image,
  });

  BranchRequest get request => BranchRequest(name, location);
}
