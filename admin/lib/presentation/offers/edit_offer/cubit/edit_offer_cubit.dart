import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/app_enums.dart';
import '../../../../domain/usecases/backend/branches/branches_usecase.dart';
import '../../../../domain/usecases/backend/offers/update_offer_usecase.dart';
import '../../../../domain/usecases/backend/services/available_services_usecase.dart';
import '../../../common/freezed/freezed.dart';
import '../../../resources/popups_manager.dart';
import '../../../resources/strings_manager.dart';
import 'edit_offer_states.dart';

class EditOfferCubit extends Cubit<EditOfferStates> {
  EditOfferCubit(
    this.offer,
    this.onEditOffer,
    this._updateOfferUseCase,
    this._branchesUseCase,
    this._servicesUseCase,
  ) : super(EditOfferInitState());
  static EditOfferCubit get(context) => BlocProvider.of(context);
  final Offer offer;
  final Function(Offer) onEditOffer;
  final UpdateOfferUseCase _updateOfferUseCase;
  final BranchesUseCase _branchesUseCase;
  final SystemServicesUseCase _servicesUseCase;
  final formKey = GlobalKey<FormState>();

  OfferObject offerObject = OfferObject(
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
    Constants.zeroD,
    Constants.zeroD,
    Constants.zeroD,
    null,
    null,
    null,
    null,
    [],
    [],
  );

  /* -------------------------------------------------------------------------- */
  /*                                  Init View                                 */
  /* -------------------------------------------------------------------------- */
  init() {
    debugPrint("Offer: ${offer.percentage}");
    offerObject.arNameController.text = offer.arName;
    offerObject.enNameController.text = offer.enName;
    /* ----------------------------- Start Date/Time ---------------------------- */
    final startDate = offer.startDateTime;
    /* ------------------------------ End Date/Time ----------------------------- */
    final endDate = offer.endDateTime;

    setStartDate(startDate);
    setStartTime(startDate);
    setEndDate(endDate);
    setEndTime(endDate);
    setPercentage((offer.percentage.toInt() * 100));

    getBranches();
    getServices();
  }

  /* -------------------------------------------------------------------------- */
  /*                             Available Branches                             */
  /* -------------------------------------------------------------------------- */
  bool loadingBranches = false;
  List<Branch> availableBranches = [];
  getBranches() async {
    loadingBranches = true;
    emit(GetBranchesLoadingState());
    final input = BranchesUseCaseInputs(
      page: 1,
      limit: 1000,
      sortBy: Constants.empty,
      order: SortType.DESC,
    );
    (await _branchesUseCase.execute(input)).fold(
      (failure) {
        loadingBranches = false;
        emit(GetBranchesErrorState());
      },
      (result) {
        availableBranches.addAll(result.items);

        final initBranches = <Branch>[];
        for (var branch in availableBranches) {
          if (offer.branches.map((item) => item.id).contains(branch.id)) {
            initBranches.add(branch);
          }
        }
        saveBranches(initBranches);
        loadingBranches = false;
        emit(GetBranchesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                             Avvailable Services                            */
  /* -------------------------------------------------------------------------- */
  bool loadingServices = false;
  List<SystemService> availableServices = [];
  getServices() async {
    loadingServices = true;
    emit(GetServicesLoadingState());
    final input = ServicesUseCaseInputs(
      page: 1,
      limit: 1000,
      sortBy: "english_Name",
      order: SortType.DESC,
    );

    (await _servicesUseCase.execute(input)).fold(
      (failure) {
        loadingServices = false;
        emit(GetServicesErrorState());
      },
      (result) {
        availableServices.addAll(result.items);
        final initServices = <SystemService>[];
        for (var service in availableServices) {
          if (offer.services.map((item) => item.id).contains(service.id)) {
            initServices.add(service);
          }
        }
        saveServices(initServices);
        loadingServices = false;
        emit(GetServicesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                               On Create Type                               */
  /* -------------------------------------------------------------------------- */
  editOffer(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    if (!(formKey.currentState?.validate() ?? false)) return;
    PopupsManager.showLoadingDialog();

    final startDateTime = offerObject.startsDate!.copyWith(
      hour: offerObject.startsTime!.hour,
      minute: offerObject.startsTime!.minute,
    );

    final endDateTime = offerObject.expiresDate!.copyWith(
      hour: offerObject.expiresTime!.hour,
      minute: offerObject.expiresTime!.minute,
    );

    /* ----------------------------- Excute Use Case ---------------------------- */
    final input = UpdateOfferUseCaseInputs(
      id: offer.id,
      offerName: offerObject.arNameController.text.trim(),
      startDateTime: startDateTime,
      endDateTime: endDateTime,
      discountPercentage: offerObject.percentage.toDouble(),
      branchIds: offerObject.branches.map((item) => item.id).toList(),
      serviceIds: offerObject.services.map((item) => item.id).toList(),
    );

    (await _updateOfferUseCase.execute(input)).fold(
      (failure) => PopupsManager.showExceptionDialog(failure.message),
      (created) {
        PopupsManager.showSuccessDialog(AppStrings.updatedSuccessfully.tr());
        onEditOffer.call(created);
        Navigator.pop(context);
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Starts At                                  */
  /* -------------------------------------------------------------------------- */
  setStartDate(DateTime datetime) {
    offerObject.startsDateController.text = IntlFormatter.dateFormat(datetime);
    offerObject = offerObject.copyWith(startsDate: datetime);
  }

  setStartTime(DateTime duration) {
    final duratioString = IntlFormatter.timeFormat(duration);
    offerObject.startsTimeController.text = duratioString;
    offerObject = offerObject.copyWith(startsTime: duration);
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Expires At                                 */
  /* -------------------------------------------------------------------------- */
  setEndDate(DateTime datetime) {
    offerObject.expiresDateController.text = IntlFormatter.dateFormat(datetime);
    offerObject = offerObject.copyWith(expiresDate: datetime);
  }

  setEndTime(DateTime duration) {
    final duratioString = IntlFormatter.timeFormat(duration);
    offerObject.expiresTimeController.text = duratioString;
    offerObject = offerObject.copyWith(expiresTime: duration);
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Branches                                  */
  /* -------------------------------------------------------------------------- */
  saveBranches(List<Branch> result) {
    offerObject = offerObject.copyWith(branches: result);
    emit(SelectBranchesState());
  }

  removeBranch(Branch branch) {
    final branches = offerObject.branches.toList();
    branches.remove(branch);
    offerObject = offerObject.copyWith(branches: branches);
    emit(RemoveBranchesState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Services                                  */
  /* -------------------------------------------------------------------------- */
  saveServices(List<SystemService> result) {
    offerObject = offerObject.copyWith(services: result);
    calculatePrices();
    emit(SelectServicesState());
  }

  removeService(SystemService service) {
    final services = offerObject.services.toList();
    services.remove(service);
    offerObject = offerObject.copyWith(services: services);
    calculatePrices();
    emit(RemoveServiceState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Percentage                                 */
  /* -------------------------------------------------------------------------- */
  setPercentage(int percent) {
    offerObject.percentageController.text = "$percent %";
    offerObject = offerObject.copyWith(percentage: percent.toDouble());

    calculatePrices();
    emit(SetPercentageState());
  }

/* -------------------------------------------------------------------------- */
/*                              Calculate Percentage                          */
/* -------------------------------------------------------------------------- */
  double calculatePercentage(double totalValue, double totalAfterDiscount) {
    if (totalValue == 0) return 0.0;

    final percentage = ((totalValue - totalAfterDiscount) / totalValue) * 100;
    offerObject = offerObject.copyWith(
      percentage: percentage,
    );

    offerObject = offerObject.copyWith(
      totalValue: totalValue,
      totalAfterDiscount: totalAfterDiscount,
      percentageController: offerObject.percentageController
        ..text = "${percentage.toStringAsFixed(1)}%",
      percentage: percentage,
    );
    emit(SetPercentageState());
    return percentage;
  }

/* -------------------------------------------------------------------------- */
/*                              Set Price                                     */
/* -------------------------------------------------------------------------- */
  void setPrices(double totalValue, String totalAfterDiscount) {
    final parsedDiscount = double.tryParse(totalAfterDiscount) ?? 0.0;
    final percentage = calculatePercentage(totalValue, parsedDiscount);

    // Update the offerObject and UI accordingly
    offerObject.percentageController.text = "${percentage.toStringAsFixed(1)}%";
    offerObject = offerObject.copyWith(
      totalValue: totalValue,
      totalAfterDiscount: parsedDiscount,
      percentage: percentage,
    );

    emit(SetPercentageState());
  }

  /* -------------------------------------------------------------------------- */
  /*                              Calculate Prices                              */
  /* -------------------------------------------------------------------------- */
  calculatePrices() {
    final services = offerObject.services;
    if (services.isEmpty) {
      offerObject = offerObject.copyWith(totalValue: 0, totalAfterDiscount: 0);
      emit(UpdatePricesState());
      return;
    }
    final totalValue =
        services.map((item) => item.price).reduce((a, b) => a + b);
    final percent = offerObject.percentage / 100;
    final totalAfterDiscount = totalValue - totalValue * percent;
    debugPrint('totalValue: $totalValue');
    debugPrint('totalAfterDiscount: $totalAfterDiscount');
    offerObject = offerObject.copyWith(
      totalValue: totalValue,
      totalAfterDiscount: totalAfterDiscount < 0 ? 0 : totalAfterDiscount,
    );

    emit(UpdatePricesState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Validator                                 */
  /* -------------------------------------------------------------------------- */
  String? fieldsValidator(String? val) =>
      val == null || val.trim().isEmpty ? AppStrings.requiredMsg.tr() : null;
  String? servicesValidator(String? val) =>
      offerObject.services.isEmpty ? AppStrings.requiredMsg.tr() : null;
  String? branchesValidator(String? val) =>
      offerObject.branches.isEmpty ? AppStrings.requiredMsg.tr() : null;
}
