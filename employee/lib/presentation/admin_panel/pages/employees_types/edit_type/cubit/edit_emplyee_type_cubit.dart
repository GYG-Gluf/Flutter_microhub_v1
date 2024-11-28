import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../domain/usecases/backend/employee_types/delete_employee_type_usecase.dart';
import '../../../../../../domain/usecases/backend/employee_types/edit_employee_type_usecase.dart';
import '../../../../../resources/helpers.dart';
import '../../../../../resources/popups_manager.dart';
import '../../../../../resources/strings_manager.dart';
import 'edit_emplyee_type_states.dart';

class EditEmployeeTypeCubit extends Cubit<EditEmployeeTypeStates> {
  EditEmployeeTypeCubit(this.type, this.onEditType, this.onDeleteType,
      this._editTypeUseCase, this._deleteTypeUseCase)
      : super(EditEmployeeTypeInitState());
  static EditEmployeeTypeCubit get(context) => BlocProvider.of(context);
  final EmployeeType type;
  final Function(EmployeeType) onEditType;
  final Function(EmployeeType) onDeleteType;
  final EditEmployeeTypeUseCase _editTypeUseCase;
  final DeleteEmployeeTypeUseCase _deleteTypeUseCase;
  final formKey = GlobalKey<FormState>();
  late final arNameController = TextEditingController(text: type.arName);
  late final enNameController = TextEditingController(text: type.enName);

  /* -------------------------------------------------------------------------- */
  /*                               On Edit Type                               */
  /* -------------------------------------------------------------------------- */
  editType(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = EditEmployeeTypeUseCaseInputs(
      id: type.id,
      enName: enNameController.text.trim(),
      arName: arNameController.text.trim(),
    );
    (await _editTypeUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (updated) {
        PopupsManager.showSuccessDialog(AppStrings.updatedSuccessfully.tr());
        onEditType.call(updated);
        Navigator.pop(context);
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Delete Type                                */
  /* -------------------------------------------------------------------------- */
  deleteType(BuildContext context) async {
    DialogsHelper.showActionConfirm(
      context,
      message: AppStrings.remove.tr(),
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _deleteTypeUseCase.execute(type.id)).fold(
          (failure) => PopupsManager.showExceptionDialog(failure.message),
          (_) {
            PopupsManager.showSuccessDialog(
                AppStrings.updatedSuccessfully.tr());
            onDeleteType.call(type);
            Navigator.pop(context);
          },
        );
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Validator                                 */
  /* -------------------------------------------------------------------------- */
  String? fieldsValidator(String? val) =>
      val == null || val.trim().isEmpty ? AppStrings.requiredMsg.tr() : null;
}
