import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../app/app_enums.dart';
import '../../../../../../domain/usecases/backend/employee_position/create_employee_position_usecase.dart';
import '../../../../../resources/strings_manager.dart';
import 'create_position_states.dart';

class CreateEmployeePositionCubit extends Cubit<CreateEmployeePositionStates> {
  CreateEmployeePositionCubit(
      this.onCreateType, this._createEmployeePositionUseCase)
      : super(CreateEmployeePositionInitState());
  static CreateEmployeePositionCubit get(context) => BlocProvider.of(context);
  final Function(EmployeePosition) onCreateType;
  final CreateEmployeePositionUseCase _createEmployeePositionUseCase;
  final formKey = GlobalKey<FormState>();
  final arNameController = TextEditingController();
  final enNameController = TextEditingController();
  UserRole? userRole;

  selectRole(UserRole role) {
    userRole = role;
    emit(SelectRoleState());
  }

  /* -------------------------------------------------------------------------- */
  /*                               On Create Type                               */
  /* -------------------------------------------------------------------------- */
  createType(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = CreateEmployeePositionUseCaseInputs(
      positionInArabic: arNameController.text.trim(),
      positionInEnglish: enNameController.text.trim(),
      role: userRole!,
    );
    (await _createEmployeePositionUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (result) {
        PopupsManager.showSuccessDialog(AppStrings.addedSuccessfully.tr());
        onCreateType.call(result);
        context.pop();
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Validator                                 */
  /* -------------------------------------------------------------------------- */
  String? fieldsValidator(String? val) =>
      val == null || val.trim().isEmpty ? AppStrings.requiredMsg.tr() : null;
}
