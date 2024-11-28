import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../../app/app_enums.dart';
import '../../../../../domain/models/backend_models.dart';
import '../../../../../domain/usecases/backend/rootosh/create_rootosh_usecase.dart';
import '../../../../../domain/usecases/backend/services/available_services_usecase.dart';
import '../../../../common/freezed/freezed.dart';
import '../../../../resources/strings_manager.dart';
import 'create_rootosh_states.dart';

class CreateRootoshCubit extends Cubit<CreateRootoshStates> {
  CreateRootoshCubit(
    this.service,
    this._createServiceUseCase,
    this.onCreate,
  ) : super(CreateRootoshInitState());
  static CreateRootoshCubit get(context) => BlocProvider.of(context);
  final SystemService service;
  final CreateRootoshUseCase _createServiceUseCase;
  final Function(Rootosh) onCreate;
  final descriptionController = TextEditingController();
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
  /*                                  On Create                                 */
  /* -------------------------------------------------------------------------- */
  final formKey = GlobalKey<FormState>();
  onCreateRootosh(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = CreateRootoshUseCaseInputs(
      serviceId: service.id,
      arabicName: serviceObject.arName.text.trim(),
      englishName: serviceObject.enName.text.trim(),
      description: descriptionController.text.trim(),
      durationMins: serviceObject.servicePeriodDuration!.inMinutes,
      monthsToExpire: serviceObject.monthsToExpire,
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
  /*                                  Validator                                 */
  /* -------------------------------------------------------------------------- */
  String? fieldsValidator(String? val) =>
      val == null || val.isEmpty ? AppStrings.requiredMsg.tr() : null;
}
