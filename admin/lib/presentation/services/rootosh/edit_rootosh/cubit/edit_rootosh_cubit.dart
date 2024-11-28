import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/domain/usecases/backend/rootosh/update_rootosh_usecase.dart';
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
import 'edit_rootosh_states.dart';

class EditRootoshCubit extends Cubit<EditRootoshStates> {
  EditRootoshCubit(
    this.service,
    this.rootosh,
    this.onEdit,
    this._updateRootoshUseCase,
  ) : super(EditRootoshInitState());
  static EditRootoshCubit get(context) => BlocProvider.of(context);
  final SystemService service;
  final Rootosh rootosh;
  final Function(Rootosh) onEdit;
  final UpdateRootoshUseCase _updateRootoshUseCase;
  late final descriptionController =
      TextEditingController(text: rootosh.description);
  /* -------------------------------------------------------------------------- */
  /*                                   Object                                   */
  /* -------------------------------------------------------------------------- */
  late ServiceObject serviceObject = ServiceObject(
    TextEditingController(text: rootosh.arName),
    TextEditingController(text: rootosh.enName),
    TextEditingController(),
    TextEditingController(text: rootosh.duration.inMinutes.toString()),
    TextEditingController(),
    TextEditingController(text: rootosh.monthsToExpire.toString()),
    Constants.zero,
    rootosh.monthsToExpire,
    rootosh.duration,
    null,
  );

  /* -------------------------------------------------------------------------- */
  /*                                  On Create                                 */
  /* -------------------------------------------------------------------------- */
  final formKey = GlobalKey<FormState>();
  onEditRootosh(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();
    final input = UpdateRootoshUseCaseInputs(
      id: rootosh.id,
      serviceId: service.id,
      arabicName: serviceObject.arName.text.trim(),
      englishName: serviceObject.enName.text.trim(),
      description: descriptionController.text.trim(),
      durationMins: serviceObject.servicePeriodDuration!.inMinutes,
      monthsToExpire: serviceObject.monthsToExpire,
    );
    (await _updateRootoshUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (created) {
        PopupsManager.dismiss();
        onEdit.call(created);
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
