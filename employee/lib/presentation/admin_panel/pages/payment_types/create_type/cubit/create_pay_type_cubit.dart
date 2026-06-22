import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../domain/usecases/backend/payment_methods/create_payment_method_usecase.dart';
import '../../../../../resources/strings_manager.dart';
import 'create_pay_type_states.dart';

class CreatePaymentTypeCubit extends Cubit<CreatePaymentTypeStates> {
  CreatePaymentTypeCubit(this.onCreateType, this._methodUseCase)
      : super(CreatePaymentTypeInitState());
  static CreatePaymentTypeCubit get(context) => BlocProvider.of(context);
  final CreatePaymentMethodUseCase _methodUseCase;
  final Function(PaymentMethod) onCreateType;
  final formKey = GlobalKey<FormState>();
  File? icon;
  final enNameController = TextEditingController();
  final arNameController = TextEditingController();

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
  createType(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = CreatePaymentMethodUseCaseInputs(
      enName: enNameController.text.trim(),
      arName: arNameController.text.trim(),
      image: icon!,
    );

    (await _methodUseCase.execute(input)).fold(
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

  bool get activeButton => icon != null;
  String get btnText =>
      icon == null ? AppStrings.uploadImage.tr() : AppStrings.addMethod.tr();
}
