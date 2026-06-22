import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/app_enums.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/constants.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/services/update_service_usecase.dart';
import '../../../common/freezed/freezed.dart';
import '../../../resources/strings_manager.dart';
import 'edit_service_states.dart';

class EditServiceCubit extends Cubit<EditServiceStates> {
  EditServiceCubit(
    this.service,
    this.onUpdated,
    this._updateServiceUseCase,
  ) : super(EditServiceInitState());
  static EditServiceCubit get(context) => BlocProvider.of(context);
  final SystemService service;
  final UpdateServiceUseCase _updateServiceUseCase;

  final Function(SystemService) onUpdated;

  bool get canEdit =>
      Constants.role != UserRole.ACCOUNTANT &&
      Constants.role != UserRole.ARTISTMANAGER;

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
  late ServiceObject serviceObject = ServiceObject(
    TextEditingController(text: service.arName),
    TextEditingController(text: service.enName),
    TextEditingController(text: service.price.toString()),
    TextEditingController(text: service.enName),
    TextEditingController(),
    TextEditingController(),
    service.rootoshNumber,
    service.monthsToExpire,
    service.duration,
    null,
  );

  init() {
    setServiceDuration(service.duration);
    setRootoshNumber(service.rootoshNumber);
    setMonthsToExpire(service.monthsToExpire);
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Servie Icon                                */
  /* -------------------------------------------------------------------------- */
  onPickIcon(dynamic image) {
    serviceObject = serviceObject.copyWith(icon: image);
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
  onEditService(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = UpdateServiceUseCaseInputs(
      id: service.id,
      arabicName: serviceObject.arName.text,
      englishName: serviceObject.enName.text,
      durationMins: serviceObject.servicePeriodDuration!.inMinutes,
      rootoshNumber: int.tryParse(serviceObject.rootoshNumber.text) ?? 0,
      monthsToExpire: serviceObject.monthsToExpire,
      price: double.tryParse(serviceObject.price.text) ?? 0.0,
      image: serviceObject.icon,
    );
    (await _updateServiceUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (created) {
        PopupsManager.dismiss();
        onUpdated.call(created);
        context.pop();
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Validator                                 */
  /* -------------------------------------------------------------------------- */
  String? fieldsValidator(String? val) =>
      val == null || val.isEmpty ? AppStrings.requiredMsg.tr() : null;
}
