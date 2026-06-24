import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CreateBranchUseCase
    extends BaseUseCase<CreateBranchUseCaseInputs, Branch> {
  final BackendRepository _repository;

  CreateBranchUseCase(this._repository);
  @override
  Future<Either<Failure, Branch>> execute(
          CreateBranchUseCaseInputs input) 
          
          async =>
      _repository.createBranch(input.request, input.image);
}

class CreateBranchUseCaseInputs {
  final String name;
  final String location;
  final dynamic image;

  CreateBranchUseCaseInputs({
    required this.name,
    required this.location,
    required this.image,
  });

  BranchRequest get request => BranchRequest(name, location);
}