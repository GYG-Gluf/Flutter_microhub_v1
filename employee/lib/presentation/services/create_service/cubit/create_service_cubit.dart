import 'dart:io'; // ignore: unused_import

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/domain/usecases/backend/services/create_service_usecase.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../domain/models/backend_models.dart';
import '../../../common/freezed/freezed.dart';
import '../../../resources/strings_manager.dart';
import 'create_service_states.dart';

class CreateServiceCubit extends Cubit<CreateServiceStates> {
  CreateServiceCubit(this._createServiceUseCase, this.onCreate)
      : super(CreateServiceInitState());
  static CreateServiceCubit get(context) => BlocProvider.of(context);
  final CreateServiceUseCase _createServiceUseCase;
  final Function(SystemService) onCreate;
  // dispose(BuildContext context) {
  //   FocusManager.instance.primaryFocus?.unfocus();
  //   serviceObject.arName.dispose();
  //   serviceObject.enName.dispose();
  //   serviceObject.price.dispose();
  //   serviceObject.servicePeriod.dispose();
  //   serviceObject.rootoshNumber.dispose();
  //   serviceObject.expiresAt.dispose();
  //   context.pop();
  // }

  /* -------------------------------------------------------------------------- */
  /*                                   Object                                   */
  /* -------------------------------------------------------------------------- */
  ServiceObject serviceObject = ServiceObject(
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    Constants.zero,
    Constants.zero,
    null,
    null,
  );

  /* -------------------------------------------------------------------------- */
  /*                                 Servie Icon                                */
  /* -------------------------------------------------------------------------- */
  onPickIcon(dynamic file) {
    serviceObject = serviceObject.copyWith(icon: file);
    emit(PickIconState());
  }

  /* -------------------------------------------------------------------------- */
  /*                           Service Period Duration                          */
  /* -------------------------------------------------------------------------- */
  setServiceDuration(Duration d) {
    final duratioString =
        d.toString().split(':').first.length == 1 ? "0$d" : d.toString();
    serviceObject.servicePeriod.text = duratioString.substring(0, 5);

    serviceObject = serviceObject.copyWith(servicePeriodDuration: d);
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Expires At                                 */
  /* -------------------------------------------------------------------------- */

  setMonthsToExpire(int d) {
    // serviceObject.expiresAt.text = IntlFormatter.dateTimeFormat(d);
    serviceObject.expiresAt.text = d.toString();
    serviceObject = serviceObject.copyWith(monthsToExpire: d);
  }

  /* -------------------------------------------------------------------------- */
  /*                               Rootosh Number                               */
  /* -------------------------------------------------------------------------- */

  setRootoshNumber(int d) {
    serviceObject.rootoshNumber.text = d.toString();
    serviceObject = serviceObject.copyWith(rootoshs: d);
  }

  /* -------------------------------------------------------------------------- */
  /*                                  On Create                                 */
  /* -------------------------------------------------------------------------- */
  final formKey = GlobalKey<FormState>();
  onCreateService(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = CreateServiceUseCaseInputs(
      arabicName: serviceObject.arName.text,
      englishName: serviceObject.enName.text,
      durationMins: serviceObject.servicePeriodDuration!.inMinutes,
      rootoshNumber: int.tryParse(serviceObject.rootoshNumber.text) ?? 0,
      monthsToExpire: serviceObject.monthsToExpire,
      price: double.tryParse(serviceObject.price.text) ?? 0.0,
      image: serviceObject.icon!,
    );
    (await _createServiceUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (created) {
        PopupsManager.dismiss();
        onCreate.call(created);
        context.pop();
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Validator                                 */
  /* -------------------------------------------------------------------------- */
  String? fieldsValidator(String? val) =>
      val == null || val.isEmpty ? AppStrings.requiredMsg.tr() : null;
  bool get activeButton => serviceObject.icon != null;
  String get btnText => serviceObject.icon == null
      ? AppStrings.uploadImage.tr()
      : AppStrings.addService.tr();
}
