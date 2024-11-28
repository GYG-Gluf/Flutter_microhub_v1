import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../domain/usecases/backend/employee_types/create_employee_type_usecase.dart';
import '../../../../../resources/strings_manager.dart';
import 'create_emplyee_type_states.dart';

class CreateEmployeeTypeCubit extends Cubit<CreateEmployeeTypeStates> {
  CreateEmployeeTypeCubit(this.onCreateType, this._createEmployeeTypeUseCase)
      : super(CreateEmployeeTypeInitState());
  static CreateEmployeeTypeCubit get(context) => BlocProvider.of(context);
  final Function(EmployeeType) onCreateType;
  final CreateEmployeeTypeUseCase _createEmployeeTypeUseCase;
  final formKey = GlobalKey<FormState>();
  final arNameController = TextEditingController();
  final enNameController = TextEditingController();

  /* -------------------------------------------------------------------------- */
  /*                               On Create Type                               */
  /* -------------------------------------------------------------------------- */
  createType(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = CreateEmployeeTypeUseCaseInputs(
      typeArabic: arNameController.text.trim(),
      typeEnglish: enNameController.text.trim(),
    );
    (await _createEmployeeTypeUseCase.execute(input)).fold(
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
