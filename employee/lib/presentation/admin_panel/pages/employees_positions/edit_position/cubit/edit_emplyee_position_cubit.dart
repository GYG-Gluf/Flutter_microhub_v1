import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../domain/usecases/backend/employee_position/delete_employee_position_usecase.dart';
import '../../../../../../domain/usecases/backend/employee_position/edit_employee_position_usecase.dart';
import '../../../../../resources/helpers.dart';
import '../../../../../resources/strings_manager.dart';
import 'edit_emplyee_position_states.dart';

class EditEmployeePositionCubit extends Cubit<EditEmployeePositionStates> {
  EditEmployeePositionCubit(
    this.position,
    this.onEditPosition,
    this.onDeletePosition,
    this._editPositionUseCase,
    this._deletePositionUseCase,
  ) : super(EditEmployeePositionInitState());
  static EditEmployeePositionCubit get(context) => BlocProvider.of(context);
  final EditEmployeePositionUseCase _editPositionUseCase;
  final DeleteEmployeePositionUseCase _deletePositionUseCase;
  final EmployeePosition position;
  final Function(EmployeePosition) onEditPosition;
  final Function(EmployeePosition) onDeletePosition;
  final formKey = GlobalKey<FormState>();
  late final arNameController =
      TextEditingController(text: position.positionInArabic);
  late final enNameController =
      TextEditingController(text: position.positionInEnglish);
  late UserRole userRole = position.role;

  selectRole(UserRole role) {
    userRole = role;
    emit(SelectRoleState());
  }


  /* -------------------------------------------------------------------------- */
  /*                               On Edit Type                               */
  /* -------------------------------------------------------------------------- */
  editType(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = EditEmployeePositionUseCaseInputs(
      id: position.id,
      role: userRole,
      positionInEnglish: enNameController.text.trim(),
      positionInArabic: arNameController.text.trim(),
    );
    (await _editPositionUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (updated) {
        PopupsManager.showSuccessDialog(AppStrings.updatedSuccessfully.tr());
        onEditPosition.call(updated);
        Navigator.pop(context);
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                              Delete Positions                              */
  /* -------------------------------------------------------------------------- */
  deletePosition(BuildContext context) async {
    DialogsHelper.showActionConfirm(
      context,
      message: AppStrings.remove.tr(),
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _deletePositionUseCase.execute(position.id)).fold(
          (failure) => PopupsManager.showExceptionDialog(failure.message),
          (_) {
            PopupsManager.showSuccessDialog(
                AppStrings.updatedSuccessfully.tr());
            onDeletePosition.call(position);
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
