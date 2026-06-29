
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/usecases/backend/branches/branch_available_time_usecase.dart';
import 'package:easybook/domain/usecases/backend/branches/branch_nearest_slot_usecase.dart';
import 'package:easybook/domain/usecases/backend/customers/create_cutomer_usecase.dart';
import 'package:easybook/presentation/resources/date_fromatter.dart';
import 'package:easybook/presentation/resources/popups_manager.dart';
import 'package:easybook/presentation/resources/routes_manager.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_multi_formatter/flutter_multi_formatter.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/app_enums.dart';
import '../../../../app/di.dart';
import '../../../../domain/models/backend_models.dart';
import '../../../../domain/usecases/backend/branches/branches_usecase.dart';
import '../../../../domain/usecases/backend/coupons/coupon_by_code_usecase.dart';
import '../../../../domain/usecases/backend/customers/get_cutomer_usecase.dart';
import '../../../../domain/usecases/backend/payment_methods/get_payment_method_usecase.dart';
import '../../../../domain/usecases/backend/receipts/create_reservation_receipt_usecase.dart';
import '../../../../domain/usecases/backend/reservations/create_reservation_usecase.dart';
import '../../../../domain/usecases/backend/services/available_services_usecase.dart';
import '../../../common/freezed/freezed.dart';
import '../../../resources/strings_manager.dart';
import 'create_reservation_states.dart';

class CreateReservationCubit extends Cubit<CreateReservationStates> {
  CreateReservationCubit(
    this._createReservationUseCase,
    this._servicesUseCase,
    this._branchesUseCase,
    this._createCustomerUseCase,
    this._getCustomerUseCase,
    this._nearestSlotUseCase,
    this._receiptUseCase,
    this._availableTimeSlotsUseCase,
    this._paymentMethodsUseCase, {
    required this.initialBranch,
    required this.initialDate,
    required this.onCreateReservation,
  }) : super(CreateReservationInitState());
  static CreateReservationCubit get(context) => BlocProvider.of(context);
  final Function() onCreateReservation;
  final CreateReservationUseCase _createReservationUseCase;
  final SystemServicesUseCase _servicesUseCase;
  final BranchesUseCase _branchesUseCase;
  final CreateCustomerUseCase _createCustomerUseCase;
  final GetCustomerUseCase _getCustomerUseCase;
  final BranchNearestSlotUseCase _nearestSlotUseCase;
  final BranchAvailableTimeSlotsUseCase _availableTimeSlotsUseCase;
  final PaymentMethodsUseCase _paymentMethodsUseCase;
  final CreateReservationReceiptUseCase _receiptUseCase;
  final depositController = TextEditingController();

  Branch? initialBranch;
  DateTime? initialDate;

  late ReservationObject reservationObject = ReservationObject(
    "+966",
    Constants.zeroD,
    Duration.zero,
    null,
    DateTime.now(),
    null,
    null,
    initialBranch,
    null,
    null,
    [],
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  );

  /* -------------------------------------------------------------------------- */
  /*                               Pages Controll                               */
  /* -------------------------------------------------------------------------- */
  final pageController = PageController();
  final clientPageKey = GlobalKey<FormState>();

  int currentPage = 0;
  goNext() {
    currentPage++;
    emit(ChangeStepState());
    pageController.nextPage(
      duration: const Duration(milliseconds: 200),
      curve: Curves.ease,
    );
  }

  goPrevius() {
    currentPage--;
    emit(ChangeStepState());
    pageController.previousPage(
      duration: const Duration(milliseconds: 200),
      curve: Curves.ease,
    );
  }

  goToServices() {
    if (!(clientPageKey.currentState?.validate() ?? false)) return;

    if (cuestomer != null &&
        cuestomer?.phoneNumber ==
            reservationObject.phoneController.text.trim()) {
      if (selectedRootosh.isNotEmpty) {
        goToCalendar();
      } else {
        goNext();
      }
    } else {
      createCustomer();
    }
  }

  goToCalendar() {
    selecTime(null);
    selectDate(initialDate ?? DateTime.now());
    getNearestTimeSlot();
    getAvailableTimeSlot();
    goNext();
  }

  /* -------------------------------------------------------------------------- */
  /*                               Customer Module                              */
  /* -------------------------------------------------------------------------- */
  Customer? cuestomer;
  bool searchedClient = false;
  // final List<String> _availableLocals = ["sa, eg"];
  String countryCode = "sa";
  String phoneCode = "+966";
  init() {
    // /* --------------------------- Get Device Country --------------------------- */
    // String? countryCode =
    //     WidgetsBinding.instance.platformDispatcher.locale.countryCode;
    // if (countryCode != "sa") {
    //   countryCode = "sa";
    // }
    // // bool exist = _availableLocals.contains(countryCode);
    // // if (!exist) {
    // //   countryCode = "sa";
    // // }
    // /* ------------------------- Get Country Phone Code ------------------------- */
    // phoneCode =
    //     PhoneCodes.getPhoneCountryDataByCountryCode(countryCode.orEmpty())
    //             ?.phoneCode ??
    //         "+966";
  }

  changeCountry(String countryC, String phoneC) {
    countryCode = countryC;
    phoneCode = phoneC;
    emit(OnChangePhoneState());
  }

  /* -------------------------------------------------------------------------- */
  /*                             Phone Verification                             */
  /* -------------------------------------------------------------------------- */
  final phoneFormKey = GlobalKey<FormState>();
  String get phoneFieldHint =>
      (PhoneCodes.getPhoneCountryDataByCountryCode(countryCode)
              ?.phoneMaskWithoutCountryCode)
          .orEmpty();

  int get validPhoneLen => phoneFieldHint.replaceAll(" ", "").length;

  String formatePhoneNumber(String phone) => '+$phoneCode$phone';
  /* -------------------------------------------------------------------------- */
  /*                                      -                                     */
  /* -------------------------------------------------------------------------- */

  getCustomer() async {
    FocusManager.instance.primaryFocus?.unfocus();

    PopupsManager.showLoadingDialog();
    _getCustomerUseCase
        .execute(reservationObject.phoneController.text.trim())
        .then(
          (usecase) => usecase.fold(
            (failure) {
              searchedClient = true;
              cuestomer = null;
              reservationObject.clientNameController.clear();
              setBirthDate(null);
              PopupsManager.dismiss();
            },
            (resut) {
              searchedClient = true;
              cuestomer = resut;
              reservationObject.clientNameController.text = resut.fullName;
              // reservationObject.notesController.text = getDefaultMessage();

              setBirthDate(resut.dateOfBirth);
              PopupsManager.dismiss();
            },
          ),
        );
  }

  onClientPhoneChanged(String value) {
    if (value.length == validPhoneLen) {
      getCustomer();
    }
  }

  createCustomer() async {
    FocusManager.instance.primaryFocus?.unfocus();

    PopupsManager.showLoadingDialog();
    final input = CreateCustomerUseCaseInputs(
      countryCode: countryCode.replaceAll("+", ""),
      phoneNumber: reservationObject.phoneController.text.trim(),
      fullName: reservationObject.clientNameController.text.trim(),
      dateOfBirth: reservationObject.clientBirthdate ?? DateTime(1, 1, 1),
    );
    _createCustomerUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failure) => PopupsManager.showExceptionDialog(failure.message),
            (resut) {
              cuestomer = resut;
              reservationObject.clientNameController.text = resut.fullName;
              // reservationObject.notesController.text = getDefaultMessage();
              setBirthDate(resut.dateOfBirth);
              PopupsManager.dismiss();
              if (selectedRootosh.isNotEmpty) {
                currentPage = 1;
                pageController
                    .animateToPage(
                      currentPage,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.ease,
                    )
                    .then((_) => goToCalendar());
              } else {
                goNext();
              }
            },
          ),
        );
  }

  /* -------------------------------------------------------------------------- */
  /*                               Client Details                               */
  /* -------------------------------------------------------------------------- */
  setBirthDate(DateTime? date) {
    reservationObject = reservationObject.copyWith(clientBirthdate: date);
    emit(SelectBirthDateState());
  }

  String get birthdateString => reservationObject.clientBirthdate == null
      ? Constants.empty
      : IntlFormatter.dateFormat(reservationObject.clientBirthdate!);

  /* -------------------------------------------------------------------------- */
  /*                             Avvailable Services                            */
  /* -------------------------------------------------------------------------- */
  bool loadingServices = false;
  List<SystemService> availableServices = [];
  getServices() async {
    availableServices.clear();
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
        loadingServices = false;
        emit(GetServicesSuccessState());
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                                    Offer                                   */
  /* -------------------------------------------------------------------------- */
  bool isSharableOffer = false;
  selectOffer(Offer offer, bool sharableOffer) {
    sharableOfferServices.clear();
    isSharableOffer = sharableOffer;
    reservationObject = reservationObject.copyWith(offer: offer);
    selectServices(offer.services);
  }

  removeSelectedOffer() {
    isSharableOffer = false;
    sharableOfferServices.clear();
    if (reservationObject.offer != null) {
      final offerServies = reservationObject.services.toList();
      offerServies.removeWhere((item) =>
          reservationObject.offer!.services.map((s) => s.id).contains(item.id));
      selectServices(offerServies);
    }
    reservationObject = reservationObject.copyWith(offer: null);
  }

  final List<SystemService> sharableOfferServices = [];
  switchSharableOfferService(SystemService service) {
    if (isSharableOfferServiceSelected(service)) {
      sharableOfferServices.removeWhere((item) => item.id == service.id);
    } else {
      sharableOfferServices.add(service);
    }
    updateTotalDuration();
    emit(SwitchSharableOfferServiceState());
  }

  bool isSharableOfferServiceSelected(SystemService service) =>
      sharableOfferServices.where((item) => item.id == service.id).isNotEmpty;

  double? get totalBeforeDisount =>
      reservationObject.offer == null || reservationObject.services.isEmpty
          ? null
          : reservationObject.services
              .map((item) => item.price)
              .reduce((a, b) => a + b);

  /* -------------------------------------------------------------------------- */
  /*                                  Branches                                  */
  /* -------------------------------------------------------------------------- */
  bool loadingBranches = false;
  List<Branch> availableBranches = [];
  getBranches() async {
    availableBranches.clear();
    loadingBranches = true;
    emit(GetBranchesLoadingState());
    final input = BranchesUseCaseInputs(
      page: 1,
      limit: 1000,
      sortBy: Constants.empty,
      order: SortType.ASC,
    );

    (await _branchesUseCase.execute(input)).fold(
      (failure) {
        loadingBranches = false;
        PopupsManager.showExceptionDialog(failure.message);
        emit(GetBranchesErrorState());
      },
      (result) {
        // if (result.items.isNotEmpty) {
        //   initialBranch = result.items.first;
        //   selectBranch(result.items.first);
        // }
        availableBranches.addAll(result.items);
        loadingBranches = false;
        emit(GetBranchesSuccessState());
      },
    );
  }

  selectBranch(Branch branch) {
    reservationObject = reservationObject.copyWith(branch: branch);
    emit(SelectBranchState());
  }

  /* -------------------------------------------------------------------------- */
  /*                               Select Services                              */
  /* -------------------------------------------------------------------------- */
  selectServices(List<SystemService> selected) {
    reservationObject = reservationObject.copyWith(services: selected);
    emit(SelectServicesState());
    updatePrice();
    updateTotalDuration();
  }

  removeService(SystemService service) {
    if (reservationObject.offer != null || giftCoupon != null) {
      removeSelectedOffer();
      selectServices([]);
    } else {
      final current = reservationObject.services.toList();
      current.remove(service);
      reservationObject = reservationObject.copyWith(services: current);
    }
    emit(SelectServicesState());
    updatePrice();
    updateTotalDuration();
  }

  updatePrice() {
    double totalCost = 0;
    if (reservationObject.services.isNotEmpty) {
      totalCost += reservationObject.services
          .map((item) => item.price)
          .reduce((a, b) => a + b);
    }

    reservationObject = reservationObject.copyWith(totalCost: totalCost);
    if (reservationObject.offer != null) {
      final cost = reservationObject.totalCost -
          reservationObject.totalCost * reservationObject.offer!.percentage;

      reservationObject = reservationObject.copyWith(totalCost: cost);
    }
    emit(CalcServicesCostState());
  }

  updateTotalDuration() {
    Duration totalDuration = Duration.zero;
    if (isSharableOffer) {
      if (sharableOfferServices.isNotEmpty) {
        final totalMinutes = sharableOfferServices
            .map((item) => item.duration.inMinutes)
            .reduce((a, b) => a + b);
        totalDuration = Duration(minutes: totalMinutes);
      }
    } else if (giftCoupon != null) {
      if (couponServices.isNotEmpty) {
        final totalMinutes = couponServices
            .map((item) => item.duration.inMinutes)
            .reduce((a, b) => a + b);
        totalDuration = Duration(minutes: totalMinutes);
      }
    } else if (reservationObject.services.isNotEmpty) {
      final totalMinutes = reservationObject.services
          .map((item) => item.duration.inMinutes)
          .reduce((a, b) => a + b);
      totalDuration = Duration(minutes: totalMinutes);
    }

    if (selectedRootosh.isNotEmpty) {
      final totalMinutes = selectedRootosh
          .map((item) => item.duration.inMinutes)
          .reduce((a, b) => a + b);
      totalDuration += Duration(minutes: totalMinutes);
    }

    reservationObject =
        reservationObject.copyWith(totalDuration: totalDuration);
    emit(CalcServicesDurationState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Date & Time                                */
  /* -------------------------------------------------------------------------- */
  bool loadingNearestSlot = false;
  TimeSlot? suggestedTimeSlot;
  getNearestTimeSlot() {
    suggestedTimeSlot = null;
    loadingNearestSlot = true;
    emit(GetNearestSlotLoadingState());
    final input = BranchNearestSlotUseCaseInputs(
      branchId: reservationObject.branch!.id,
      services:
          isSharableOffer ? sharableOfferServices : reservationObject.services,
      rootosh: selectedRootosh,
    );
    _nearestSlotUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failure) {
              loadingNearestSlot = false;
              emit(GetNearestSlotErrorState());
            },
            (result) {
              loadingNearestSlot = false;
              suggestedTimeSlot = result;
              suggestedTimeSlot?.duration =
                  reservationObject.totalDuration.inMinutes;
              emit(GetNearestSlotSuccessState());
            },
          ),
        );
  }

  initializeDefaultMessage() {
    reservationObject.notesController.text = """
مرحبًا ${(cuestomer?.fullName).orEmpty()}،
تم تأكيد موعدك بنجاح بتاريخ ${(reservationObject.date?.localFormat).orEmpty()} الساعه ${(reservationObject.time?.toLocal().localTimeFormat).orEmpty()} 🌸\nنتطلع لخدمتِك ومنحِك تجربة ممیزة! 💕
""";
  }

  /* -------------------------------------------------------------------------- */
  /*                                   Rootsh                                   */
  /* -------------------------------------------------------------------------- */
  final List<Rootosh> selectedRootosh = [];

  selectRootoch(Rootosh rootosh) {
    if (checkRootroshSelected(rootosh)) {
      selectedRootosh.removeWhere((r) => r.id == rootosh.id);
    } else {
      selectedRootosh.add(rootosh);
    }
    updateTotalDuration();
    emit(SelectRootoshState());
  }

  bool checkRootroshSelected(Rootosh rootosh) =>
      selectedRootosh.where((r) => r.id == rootosh.id).isNotEmpty;

  /* -------------------------------------------------------------------------- */
  /*                            SELECT NEAREST SLOTY                            */
  /* -------------------------------------------------------------------------- */
  selectNearestSlot() {
    if (suggestedTimeSlot!.from.day != reservationObject.date?.day) {
      reservationObject =
          reservationObject.copyWith(date: suggestedTimeSlot!.from);
      getAvailableTimeSlot().then((_) {
        selecTime(suggestedTimeSlot!.from);
        // reservationObject.notesController.text = getDefaultMessage();
        emit(SelectDateState());
      });
    } else {
      selecTime(suggestedTimeSlot!.from);
    }
  }

  /* -------------------------------------------------------------------------- */
  /*                             Get Payment Types                             */
  /* -------------------------------------------------------------------------- */
  bool loadingPaymentMethods = false;
  bool paymentMethodsError = false;

  List<PaymentMethod> paymentTypes = [];
  getPaymentTypes() async {
    paymentMethodsError = false;
    loadingPaymentMethods = true;
    emit(PaymentTypesLoadingState());
    (await _paymentMethodsUseCase.execute(null)).fold(
      (failure) {
        loadingPaymentMethods = false;
        paymentMethodsError = true;
        emit(PaymentTypesErrorState());
      },
      (result) {
        paymentTypes.clear();
        paymentTypes.addAll(result);
        loadingPaymentMethods = false;
        paymentMethodsError = false;
        emit(PaymentTypesSuccessState());
      },
    );
  }

  selectPaymentMethod(PaymentMethod method) {
    reservationObject = reservationObject.copyWith(paymentMethod: method);
    emit(SelectPaymentMethodState());
  }

  /* -------------------------------------------------------------------------- */
  /*                               Available Slots                              */
  /* -------------------------------------------------------------------------- */
  bool loadingAvaiableSlots = true;
  final List<TimeSlot> availbelSlots = [];

  Future getAvailableTimeSlot() async {
    loadingAvaiableSlots = true;
    selecTime(null);
    availbelSlots.clear();
    // selectedSlot = null;

    emit(GetNearestSlotLoadingState());
    final input = BranchAvailableTimeInputs(
      branchId: reservationObject.branch!.id,
      duration: reservationObject.totalDuration.inMinutes,
      date: reservationObject.date!,
    );

    return await _availableTimeSlotsUseCase.execute(input).then(
          (usecase) => usecase.fold(
            (failure) {
              loadingAvaiableSlots = false;
              // PopupsManager.showExceptionDialog(failure.message);
              emit(GetNearestSlotErrorState());
            },
            (result) {
              loadingAvaiableSlots = false;
              // availbelSlots.addAll(result.items);
              availbelSlots.clear();

              for (var item in result) {
                if (availbelSlots.where((slot) {
                  var diff = slot.from.difference(item.from);
                  if (diff.isNegative) {
                    diff * -1;
                  }
                  return diff.inMinutes > 1;
                }).isEmpty) {
                  availbelSlots.add(item);
                }
              }
              availbelSlots.sort((a, b) => a.from.compareTo(b.from));
              emit(GetNearestSlotSuccessState());
            },
          ),
        );
  }

  TimeSlot? get selectedSlot => reservationObject.time == null ||
          availbelSlots.isEmpty ||
          loadingAvaiableSlots
      ? null
      : availbelSlots.firstWhere((item) =>
          item.from.hour == reservationObject.time?.hour &&
          item.from.minute == reservationObject.time?.minute);

  List<DateTime> get availableDates =>
      availbelSlots.map((item) => item.from).toList();

  bool checkDateAvailable(DateTime date) =>
      true; //findMatchedDates(date).isNotEmpty;

  get selectedDateTimeSlots =>
      reservationObject.date == null ? <TimeSlot>[] : availbelSlots.toList();

  Iterable<DateTime> findMatchedDates(DateTime date) =>
      availableDates.where((item) =>
          item.toString().substring(0, 10) == date.toString().substring(0, 10));

  selectDate(DateTime? date) {
    reservationObject = reservationObject.copyWith(date: date);
    getAvailableTimeSlot();
    emit(SelectDateState());
  }

  selecTime(DateTime? time) {
    reservationObject = reservationObject.copyWith(time: time);
    emit(SelectTimeState());
  }

  String get regesterationTime => reservationObject.time == null
      ? Constants.empty
      : IntlFormatter.timeFormat(reservationObject.time!);

  /* -------------------------------------------------------------------------- */
  /*                                   Deposit                                  */
  /* -------------------------------------------------------------------------- */
  onPickDeposit(dynamic image) {
    reservationObject = reservationObject.copyWith(deposit: image);
    emit(PickDepositState());
  }

  /* -------------------------------------------------------------------------- */
  /*                             Create Reservation                             */
  /* -------------------------------------------------------------------------- */
  final depositKey = GlobalKey<FormState>();
  double get depositValue => (double.tryParse(depositController.text)).orZero();
  createReservation(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();

    if (!(depositKey.currentState?.validate() ?? false) &&
        giftCoupon == null &&
        selectedRootosh.isEmpty) {
      return;
    }

    PopupsManager.showLoadingDialog();
    final reservationDate = reservationObject.date!;
    final reservationTime = reservationObject.time!;
    final orderDate = DateTime(
      reservationDate.year,
      reservationDate.month,
      reservationDate.day,
      reservationTime.hour,
      reservationTime.minute,
    );
    debugPrint(reservationDate.toString());
    debugPrint(DateFormat('yyyy-MM-dd').format(reservationDate));
    debugPrint(reservationObject.branch!.id);

    final input = CreateReservationUseCaseInputs(
      branchId: reservationObject.branch!.id,
      offerId: isSharableOffer ? null : reservationObject.offer?.id,
      sharableOfferId: isSharableOffer ? reservationObject.offer?.id : null,
      paymentId: reservationObject.paymentMethod?.id ?? '',
      countryCode: reservationObject.countryCode,
      deposit: (double.tryParse(depositController.text)).orZero(),
      phoneNumber: reservationObject.phoneController.text.trim(),
      fullName: reservationObject.clientNameController.text.trim(),
      dateOfBirth: reservationObject.clientBirthdate!,
      day: DateFormat('yyyy-MM-dd').format(reservationDate),
      customStartTime: reservationObject.time,
      notes: reservationObject.notesController.text.trim(),
      couponCode: giftCoupon?.couponCode,
      colorCode: selectedColorCode,
      image: reservationObject.deposit,
      servicesIds: (isSharableOffer
              ? sharableOfferServices
              : (giftCoupon != null
                  ? couponServices
                  : reservationObject.services))
          .map((item) => item.id)
          .toList(),
      rootoshIds: selectedRootosh.map((item) => item.id).toList(),
    );

    (await _createReservationUseCase.execute(input)).fold(
      (failure) => {
        PopupsManager.showExceptionDialog(failure.message),
      },
      (result) {
        onCreateReservation.call();
        createReceipt(context, result.id);
      },
    );
  }

  /* -------------------------------------------------------------------------- */
  /*                               Create Receipt                               */
  /* -------------------------------------------------------------------------- */
  createReceipt(BuildContext context, String reservationId) {
    _receiptUseCase
        .execute(
          ReservationReceiptUseCaseInputs(
            reservationId,
            reservationObject.notesController.text.trim(),
          ),
        )
        .then(
          (usecase) => usecase.fold(
            (failure) {
              PopupsManager.showExceptionDialog(failure.message);
            },
            (result) {
              PopupsManager.showSuccessDialog(
                AppStrings.addedSuccessfully.tr(),
              );

              final reservationDate = reservationObject.date!;
              final reservationTime = reservationObject.time!;
              final orderDate = DateTime.utc(
                reservationDate.year,
                reservationDate.month,
                reservationDate.day,
                reservationTime.hour,
                reservationTime.minute,
              );

              result.orderDate = orderDate;
              if (Constants.role == UserRole.COORDINATOR) {
                Navigator.of(context).popUntil(
                    (route) => route.settings.name == Routes.adminMain);
              } else {
                context.replace(Routes.adminMain);
              }
              context.push(Routes.ticket, extra: result);
            },
          ),
        );
  }

  /* ------------------------------------ - ----------------------------------- */

  /* -------------------------------------------------------------------------- */
  /*                                 Gift Coupon                                */
  /* -------------------------------------------------------------------------- */
  GiftCoupon? giftCoupon;
  bool loadingGiftCoupon = false;
  final couponCodeController = TextEditingController();
  getGiftCoupon() {
    FocusManager.instance.primaryFocus?.unfocus();
    if (couponCodeController.text.isEmpty) return;
    PopupsManager.showLoadingDialog();
    instance<CouponByCodeUseCase>()
        .execute(couponCodeController.text.trim())
        .then(
          (usecase) => usecase.fold(
            (failure) {
              PopupsManager.showExceptionDialog(failure.message);
            },
            (result) {
              giftCoupon = result;
              selectServices(result.leftServices);

              reservationObject = reservationObject.copyWith(offer: null);

              emit(GetGiftCouponSuccessState());
              PopupsManager.showSuccessDialog(
                  AppStrings.addedSuccessfully.tr());
            },
          ),
        );
  }

  removeSelectedGiftCoupon() {
    if (giftCoupon?.leftServices != null) {
      final couponServices = giftCoupon!.leftServices.toList();
      couponServices.removeWhere((item) =>
          giftCoupon!.leftServices.map((s) => s.id).contains(item.id));
      selectServices(couponServices);
    }
    giftCoupon = null;
  }

  final List<SystemService> couponServices = [];
  switchCouponService(SystemService service) {
    if (isCouponServiceSelected(service)) {
      couponServices.removeWhere((item) => item.id == service.id);
    } else {
      couponServices.add(service);
    }
    updateTotalDuration();
    emit(SwitchSharableOfferServiceState());
  }

  bool isCouponServiceSelected(SystemService service) =>
      couponServices.where((item) => item.id == service.id).isNotEmpty;

  /* -------------------------------------------------------------------------- */
  /*                                Color Code                                 */
  /* -------------------------------------------------------------------------- */
  static const List<String> bookingColors = [
    '#000000', '#22C55E', '#EF4444', '#EAB308', '#3B82F6',
    '#F97316', '#A855F7', '#EC4899', '#14B8A6', '#06B6D4',
    '#8B5CF6', '#F59E0B', '#10B981', '#6366F1', '#DC2626',
    '#84CC16', '#0EA5E9', '#D97706', '#BE185D', '#475569',
  ];

  String? selectedColorCode;

  selectColor(String? colorHex) {
    selectedColorCode = colorHex;
    emit(SelectColorState());
  }

  /* -------------------------------------------------------------------------- */
  /*                                 Validators                                 */
  /* -------------------------------------------------------------------------- */
  String? fieldsValidator(String? val) =>
      val == null || val.isEmpty ? AppStrings.requiredMsg.tr() : null;
  String? depositValidator(String? val) =>
      val == null || val.isEmpty ? AppStrings.requiredMsg.tr() : null;
}
