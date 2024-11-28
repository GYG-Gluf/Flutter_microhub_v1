import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/usecases/backend/branches/create_branch_usecase.dart';
import '../../../../domain/usecases/backend/branches/edit_branch_usecase.dart';
import '../../../resources/strings_manager.dart';
import 'edit_branch_states.dart';

class EditBranchCubit extends Cubit<EditBranchStates> {
  EditBranchCubit(this.branch, this.onEditBranch, this._editBranchUseCase)
      : super(EditBranchInitState());
  static EditBranchCubit get(context) => BlocProvider.of(context);
  final EditBranchUseCase _editBranchUseCase;
  final Branch branch;
  final Function(Branch) onEditBranch;
  final formKey = GlobalKey<FormState>();
  File? icon;
  late final nameController = TextEditingController(text: branch.name);
  late final locationController = TextEditingController(text: branch.location);

  /* -------------------------------------------------------------------------- */
  /*                                On Pick Icon                                */
  /* -------------------------------------------------------------------------- */
  onPickIcon(File file) {
    icon = file;
    emit(PickIconState());
  }

  /* -------------------------------------------------------------------------- */
  /*                               On Create Type                               */
  /* -------------------------------------------------------------------------- */
  editBranch(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = EditBranchUseCaseInputs(
      id: branch.id,
      name: nameController.text.trim(),
      location: locationController.text.trim(),
      image: icon,
    );
    (await _editBranchUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (result) {
        PopupsManager.dismiss();
        onEditBranch.call(result);
        Navigator.pop(context);
      },
    );
  }
  
  /* -------------------------------------------------------------------------- */
  /*                                  Validator                                 */
  /* -------------------------------------------------------------------------- */
  String? fieldsValidator(String? val) =>
      val == null || val.trim().isEmpty ? AppStrings.requiredMsg.tr() : null;
}


