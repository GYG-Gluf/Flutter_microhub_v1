import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/usecases/backend/branches/create_branch_usecase.dart';
import '../../../resources/strings_manager.dart';
import 'create_branch_states.dart';

class CreateBranchCubit extends Cubit<CreateBranchStates> {
  CreateBranchCubit(this.onCreateBranch, this._createBranchUseCase)
      : super(CreateBranchInitState());
  static CreateBranchCubit get(context) => BlocProvider.of(context);
  final CreateBranchUseCase _createBranchUseCase;
  final Function(Branch) onCreateBranch;
  final formKey = GlobalKey<FormState>();
  
  File? icon;
  final nameController = TextEditingController();
  final locationController = TextEditingController();

  /* -------------------------------------------------------------------------- */
  /*                                On Pick Icon                                */
  /* -------------------------------------------------------------------------- */
  onPickIcon(dynamic file) {
    icon = file;
    emit(PickIconState());
  }

  /* -------------------------------------------------------------------------- */
  /*                               On Create Type                               */
  /* -------------------------------------------------------------------------- */
  createBranch(BuildContext context) async {

    FocusManager.instance.primaryFocus?.unfocus();

    if (!(formKey.currentState?.validate() ?? false)) return;

    PopupsManager.showLoadingDialog();


    final input = CreateBranchUseCaseInputs(
      name: nameController.text.trim(),
      location: locationController.text.trim(),
      image: icon!,
    );
    
    (await _createBranchUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (result) {
        PopupsManager.dismiss();
        onCreateBranch.call(result);
        Navigator.pop(context);
      },
    );
  }

  bool get activeButton => icon != null;
  String get btnText =>
      icon == null ? AppStrings.uploadImage.tr() : AppStrings.addBranch.tr();
  /* -------------------------------------------------------------------------- */
  /*                                  Validator                                 */
  /* -------------------------------------------------------------------------- */
  String? fieldsValidator(String? val) =>
      val == null || val.trim().isEmpty ? AppStrings.requiredMsg.tr() : null;
}
