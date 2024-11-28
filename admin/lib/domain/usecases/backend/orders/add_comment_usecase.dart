import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class AddOrderCommentUseCase
    extends BaseUseCase<AddOrderCommentUseCaseInputs, OrderComment> {
  final BackendRepository _repository;

  AddOrderCommentUseCase(this._repository);
  @override
  Future<Either<Failure, OrderComment>> execute(
          AddOrderCommentUseCaseInputs input) async =>
      _repository.addComment(
          input.orderId, input.content, [input.imageBefore, input.imageAfter]);
}

class AddOrderCommentUseCaseInputs {
  final String orderId;
  final String content;
  final File imageBefore;
  final File imageAfter;

  AddOrderCommentUseCaseInputs({
    required this.orderId,
    required this.content,
    required this.imageBefore,
    required this.imageAfter,
  });
}
