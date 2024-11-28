import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../domain/usecases/backend/branches/create_branch_usecase.dart';
import '../../../../domain/usecases/backend/branches/edit_branch_usecase.dart';
import '../../../../domain/usecases/backend/orders/add_comment_usecase.dart';
import '../../../resources/strings_manager.dart';
import 'add_comment_states.dart';

class OrderCommentCubit extends Cubit<OrderCommentStates> {
  OrderCommentCubit(
      this.order, this.onOrderComment, this._addOrderCommentUseCase)
      : super(OrderCommentInitState());
  final AddOrderCommentUseCase _addOrderCommentUseCase;
  static OrderCommentCubit get(context) => BlocProvider.of(context);
  final String order;
  final Function(OrderComment) onOrderComment;
  final formKey = GlobalKey<FormState>();
  File? before;
  File? after;
  final notesController = TextEditingController();

  /* -------------------------------------------------------------------------- */
  /*                                On Pick Icon                                */
  /* -------------------------------------------------------------------------- */
  onAddBefore(File file) {
    before = file;
    emit(PickIconState());
  }

  onAddAfter(File file) {
    after = file;
    emit(PickIconState());
  }

  /* -------------------------------------------------------------------------- */
  /*                               On Create Type                               */
  /* -------------------------------------------------------------------------- */
  addCommnet(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = AddOrderCommentUseCaseInputs(
      orderId: order,
      content: notesController.text.trim(),
      imageBefore: before!,
      imageAfter: after!,
    );

    _addOrderCommentUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (result) {
              PopupsManager.showSuccessDialog(
                  AppStrings.addedSuccessfully.tr());
              onOrderComment.call(result);
              context.pop();
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Validator                                 */
  /* -------------------------------------------------------------------------- */
  String? fieldsValidator(String? val) =>
      val == null || val.trim().isEmpty ? AppStrings.requiredMsg.tr() : null;

  String get btnText =>
      after == null ? AppStrings.imageAfter.tr() : AppStrings.addCommnet.tr();
}
