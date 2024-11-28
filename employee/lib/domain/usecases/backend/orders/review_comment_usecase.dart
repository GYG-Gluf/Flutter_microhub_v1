import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:easybook/data/network/handlers/failure.dart';

import '../../../../app/app_enums.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class ReviewCommentUseCase
    extends BaseUseCase<ReviewCommentUseCaseInputs, void> {
  final BackendRepository _repository;

  ReviewCommentUseCase(this._repository);
  @override
  Future<Either<Failure, void>> execute(
          ReviewCommentUseCaseInputs input) async =>
      _repository.addReview(input.request);
}

class ReviewCommentUseCaseInputs {
  final int newestRating;
  final int oldestRating;
  final String order;
  final String commentBefore;
  final String commentAfter;

  ReviewCommentUseCaseInputs({
    required this.newestRating,
    required this.oldestRating,
    required this.order,
    required this.commentBefore,
    required this.commentAfter,
  });

  ReviewRequest get request => ReviewRequest(
        newestRating,
        oldestRating,
        order,
        commentBefore,
        commentAfter,
      );
}
