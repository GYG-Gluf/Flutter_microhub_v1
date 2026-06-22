import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../domain/usecases/backend/payment_methods/delete_payment_method_usecase.dart';
import '../../../../../../domain/usecases/backend/payment_methods/edit_payment_method_usecase.dart';
import '../../../../../resources/helpers.dart';
import '../../../../../resources/popups_manager.dart';
import '../../../../../resources/strings_manager.dart';
import 'edit_pay_type_states.dart';

class EditPaymentTypeCubit extends Cubit<EditPaymentTypeStates> {
  EditPaymentTypeCubit(
    this.type,
    this.onEditMethod,
    this.onDeleteMethod,
    this._editTypeUseCase,
    this._deleteTypeUseCase,
  ) : super(EditPaymentTypeInitState());
  static EditPaymentTypeCubit get(context) => BlocProvider.of(context);
  final PaymentMethod type;
  final Function(PaymentMethod) onEditMethod;
  final Function(PaymentMethod) onDeleteMethod;
  final EditPaymentMethodUseCase _editTypeUseCase;
  final DeletePaymentMethodUseCase _deleteTypeUseCase;
  final formKey = GlobalKey<FormState>();
  late final arNameController = TextEditingController(text: type.arName);
  late final enNameController = TextEditingController(text: type.enName);
  File? icon;

  /* -------------------------------------------------------------------------- */
  /*                                On Pick Icon                                */
  /* -------------------------------------------------------------------------- */
  onPickIcon(dynamic file) {
    icon = file;
    emit(PickIconState());
  }

  /* -------------------------------------------------------------------------- */
  /*                               On Edit Type                               */
  /* -------------------------------------------------------------------------- */
  editMethod(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = EditPaymentMethodUseCaseInputs(
      id: type.id,
      enName: enNameController.text.trim(),
      arName: arNameController.text.trim(),
      image: icon,
    );
    (await _editTypeUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (updated) {
        PopupsManager.showSuccessDialog(AppStrings.updatedSuccessfully.tr());
        onEditMethod.call(updated);
        Navigator.pop(context);
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Delete Type                                */
  /* -------------------------------------------------------------------------- */
  deleteMethod(BuildContext context) async {
    DialogsHelper.showActionConfirm(
      context,
      message: AppStrings.remove.tr(),
      onConfirm: () async {
        PopupsManager.showLoadingDialog();
        (await _deleteTypeUseCase.execute(type.id)).fold(
          (failure) => PopupsManager.showExceptionDialog(failure.message),
          (_) {
            PopupsManager.showSuccessDialog(
              AppStrings.updatedSuccessfully.tr(),
            );
            onDeleteMethod.call(type);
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
