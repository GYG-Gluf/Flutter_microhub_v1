import 'dart:convert';
import 'dart:isolate';

import 'package:dio/dio.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/domain/usecases/backend/orders/orders_by_employee_usecase.dart';
import 'package:easybook/domain/usecases/backend/orders/payment_getaway_report_usecase.dart';
import 'package:easybook/domain/usecases/backend/orders/refunded_orders_usecase.dart';
import 'package:easybook/domain/usecases/backend/orders/services_report_usecase.dart';
import 'package:easybook/domain/usecases/backend/reports/admin_report_usecase.dart';
import 'package:easybook/domain/usecases/backend/reports/current_employee_orders_report_usecase.dart';
import 'package:easybook/domain/usecases/backend/reports/services_report_usecase.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/data_source/backend_data_source.dart';
import '../data/local/file_picker.dart';
import '../data/local/system_lookup.dart';
import '../data/network/api/app_api.dart';
import '../data/network/network_services/dio_factory.dart';
import '../data/network/network_services/network_info.dart';
import '../data/repositories/backend_repository_impl.dart';
import '../domain/repositories/backend_repository.dart';
import '../domain/usecases/backend/auth/forget_password_usecase.dart';
import '../domain/usecases/backend/auth/login_usecase.dart';
import '../domain/usecases/backend/auth/register_usecase.dart';
import '../domain/usecases/backend/auth/reset_password_usecase.dart';
import '../domain/usecases/backend/auth/verify_otp_usecase.dart';
import '../domain/usecases/backend/branches/add_time_frame_usecase.dart';
import '../domain/usecases/backend/branches/branch_available_time_usecase.dart';
import '../domain/usecases/backend/branches/branch_calendar_usecase.dart';
import '../domain/usecases/backend/branches/branch_nearest_slot_usecase.dart';
import '../domain/usecases/backend/branches/branch_time_frames_usecase.dart';
import '../domain/usecases/backend/branches/branches_usecase.dart';
import '../domain/usecases/backend/branches/create_branch_usecase.dart';
import '../domain/usecases/backend/branches/edit_branch_usecase.dart';
import '../domain/usecases/backend/branches/edit_time_frame_usecase.dart';
import '../domain/usecases/backend/coupons/coupon_by_code_usecase.dart';
import '../domain/usecases/backend/coupons/coupon_by_id_usecase.dart';
import '../domain/usecases/backend/coupons/create_gift_coupon_usecase.dart';
import '../domain/usecases/backend/coupons/update_coupon_usecase.dart';
import '../domain/usecases/backend/customers/create_cutomer_usecase.dart';
import '../domain/usecases/backend/customers/customer_comments_usecase.dart';
import '../domain/usecases/backend/customers/customers_usecase.dart';
import '../domain/usecases/backend/customers/get_cutomer_usecase.dart';
import '../domain/usecases/backend/customers/searh_filter_usecase.dart';
import '../domain/usecases/backend/employee_position/create_employee_position_usecase.dart';
import '../domain/usecases/backend/employee_position/delete_employee_position_usecase.dart';
import '../domain/usecases/backend/employee_position/edit_employee_position_usecase.dart';
import '../domain/usecases/backend/employee_position/get_employee_positions_usecase.dart';
import '../domain/usecases/backend/employee_types/create_employee_type_usecase.dart';
import '../domain/usecases/backend/employee_types/delete_employee_type_usecase.dart';
import '../domain/usecases/backend/employee_types/edit_employee_type_usecase.dart';
import '../domain/usecases/backend/employee_types/get_employee_types_usecase.dart';
import '../domain/usecases/backend/employees/artist_comments_usecase.dart';
import '../domain/usecases/backend/employees/create_employee_usecase.dart';
import '../domain/usecases/backend/employees/get_employee_usecase.dart';
import '../domain/usecases/backend/employees/get_profile_usecase.dart';
import '../domain/usecases/backend/employees/my_reviews_usecase.dart';
import '../domain/usecases/backend/employees/top_artists_usecase.dart';
import '../domain/usecases/backend/employees/update_employee_usecase.dart';
import '../domain/usecases/backend/offers/active_offers_usecase.dart';
import '../domain/usecases/backend/offers/create_offer_usecase.dart';
import '../domain/usecases/backend/offers/delete_offer_usecase.dart';
import '../domain/usecases/backend/offers/offers_usecase.dart';
import '../domain/usecases/backend/offers/update_offer_active_usecase.dart';
import '../domain/usecases/backend/offers/update_offer_usecase.dart';
import '../domain/usecases/backend/orders/add_comment_usecase.dart';
import '../domain/usecases/backend/orders/artist_orders_usecase.dart';
import '../domain/usecases/backend/orders/assign_order_usecase.dart';
import '../domain/usecases/backend/orders/cancel_coupon_usecase.dart';
import '../domain/usecases/backend/orders/change_order_branch_usecase.dart';
import '../domain/usecases/backend/orders/change_order_datetime_usecase.dart';
import '../domain/usecases/backend/orders/change_order_status_usecase.dart';
import '../domain/usecases/backend/orders/change_payment_status_usecase.dart';
import '../domain/usecases/backend/orders/change_rootosh_order_datetime_usecase.dart';
import '../domain/usecases/backend/orders/first_time_order_usecase.dart';
import '../domain/usecases/backend/orders/order_action_history.dart';
import '../domain/usecases/backend/orders/order_comments_usecase.dart';
import '../domain/usecases/backend/orders/order_details_usecase.dart';
import '../domain/usecases/backend/orders/order_review_usecase.dart';
import '../domain/usecases/backend/orders/orders_usecase.dart';
import '../domain/usecases/backend/orders/refund_order_usecase.dart';
import '../domain/usecases/backend/orders/review_comment_usecase.dart';
import '../domain/usecases/backend/payment_methods/create_payment_method_usecase.dart';
import '../domain/usecases/backend/payment_methods/delete_payment_method_usecase.dart';
import '../domain/usecases/backend/payment_methods/edit_payment_method_usecase.dart';
import '../domain/usecases/backend/payment_methods/get_payment_method_usecase.dart';
import '../domain/usecases/backend/receipts/create_reservation_receipt_usecase.dart';
import '../domain/usecases/backend/receipts/get_receipts_usecase.dart';
import '../domain/usecases/backend/receipts/get_reservation_receipt_usecase.dart';
import '../domain/usecases/backend/receipts/get_reservation_refnud_usecase.dart';
import '../domain/usecases/backend/reports/branch_count_usecase.dart';
import '../domain/usecases/backend/reports/branches_report_usecase.dart';
import '../domain/usecases/backend/reports/customer_count_usecase.dart';
import '../domain/usecases/backend/reports/employee_count_usecase.dart';
import '../domain/usecases/backend/reports/employee_orders_report_usecase.dart';
import '../domain/usecases/backend/reports/home_analysis_usecase.dart';
import '../domain/usecases/backend/reports/offers_report_usecase.dart';
import '../domain/usecases/backend/reports/orders_financials_usecase.dart';
import '../domain/usecases/backend/reports/orders_report_usecase.dart';
import '../domain/usecases/backend/reports/service_count_usecase.dart';
import '../domain/usecases/backend/reports/sharable_offers_report_usecase.dart';
import '../domain/usecases/backend/reports/top_reservations_usecase.dart';
import '../domain/usecases/backend/reservations/create_reservation_usecase.dart';
import '../domain/usecases/backend/reservations/reservations_usecase.dart';
import '../domain/usecases/backend/rootosh/create_rootosh_usecase.dart';
import '../domain/usecases/backend/rootosh/delete_rootosh_usecase.dart';
import '../domain/usecases/backend/rootosh/rootosh_usecase.dart';
import '../domain/usecases/backend/rootosh/service_rootosh_usecase.dart';
import '../domain/usecases/backend/rootosh/update_rootosh_usecase.dart';
import '../domain/usecases/backend/services/available_services_usecase.dart';
import '../domain/usecases/backend/services/create_service_usecase.dart';
import '../domain/usecases/backend/services/update_service_usecase.dart';
import '../domain/usecases/backend/sharable_offers/active_offers_usecase.dart';
import '../domain/usecases/backend/sharable_offers/create_offer_usecase.dart';
import '../domain/usecases/backend/sharable_offers/delete_offer_usecase.dart';
import '../domain/usecases/backend/sharable_offers/offers_usecase.dart';
import '../domain/usecases/backend/sharable_offers/update_offer_active_usecase.dart';
import '../domain/usecases/backend/sharable_offers/update_offer_usecase.dart';
import 'app_preferences.dart';

var instance = GetIt.instance;

Future<void> initAppModule() async {
  /* -------------------------- System Look Up Module ------------------------- */
  await initSystemLookUpModule();
  /* ------------------------------ Cache Module ------------------------------ */
  await initCacheModule();
  /* ------------------------------ Locale Services Module ------------------------------ */
  await initAppServicesModule();
  /* ------------------------ Remote Data Source Module ----------------------- */
  await initRemoteSourceModule();
}

/* -------------------------------------------------------------------------- */
/*                          Remote Data Source Module                         */
/* -------------------------------------------------------------------------- */
Future<void> initRemoteSourceModule() async {
  if (instance.isRegistered<DioFactory>()) {
    instance.unregister<NetworkInfo>();
    instance.unregister<DioFactory>();
    instance.unregister<AppServiceClient>();
    instance.unregister<RemoteDataSource>();
    instance.unregister<BackendRepository>();
  }

  instance.registerLazySingleton<NetworkInfo>(
      () => NetworkInfoImp(InternetConnection()));

  /* ------------------------------- Dio Factory ------------------------------ */
  instance.registerLazySingleton<DioFactory>(() => DioFactory(instance()));

  Dio dio = instance<DioFactory>().dio;

  /* ------------------------------- API Client ------------------------------- */
  instance.registerLazySingleton<AppServiceClient>(
    () => AppServiceClient(dio,
        baseUrl: kDebugMode ? Constants.testingBaseUrl : Constants.baseUrl),
  );

  /* --------------------------- Remote Data Source --------------------------- */
  instance.registerLazySingleton<RemoteDataSource>(
      () => RemoteDataSourceImpl(instance()));

  /* ------------------------------- Repository ------------------------------- */
  instance.registerLazySingleton<BackendRepository>(
      () => BackendRepositoryImpl(instance(), instance()));
}

/* -------------------------------------------------------------------------- */
/*                            Authentication Module                           */
/* -------------------------------------------------------------------------- */
Future<void> initAuthenticationModule() async {
  /* ----------------------------- Login Use Case ----------------------------- */
  if (!instance.isRegistered<LoginUseCase>()) {
    instance.registerLazySingleton<LoginUseCase>(
      () => LoginUseCase(instance()),
    );
  }
  /* ---------------------------- Register Use Case --------------------------- */
  if (!instance.isRegistered<RegisterUseCase>()) {
    instance.registerLazySingleton<RegisterUseCase>(
      () => RegisterUseCase(instance()),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                           Forget Password Module                           */
/* -------------------------------------------------------------------------- */
Future<void> initForgetPasswordModule() async {
  if (!instance.isRegistered<ForgetPasswordUseCase>()) {
    instance.registerLazySingleton<ForgetPasswordUseCase>(
      () => ForgetPasswordUseCase(instance()),
    );
  }
  if (!instance.isRegistered<VerifyOtpUseCase>()) {
    instance.registerLazySingleton<VerifyOtpUseCase>(
      () => VerifyOtpUseCase(instance()),
    );
  }
  if (!instance.isRegistered<ResetPasswordUseCase>()) {
    instance.registerLazySingleton<ResetPasswordUseCase>(
      () => ResetPasswordUseCase(instance()),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                 Main Module                                */
/* -------------------------------------------------------------------------- */
initMainModule() {
  initBranchesModule();
  initRootoshModule();
  initOffersModule();
  initEmployeesModule();
  initReservationsModule();
  initReportsModule();
}

/* -------------------------------------------------------------------------- */
/*                          Initialize Profile Module                         */
/* -------------------------------------------------------------------------- */
Future<void> initProfileModule() async {}

/* -------------------------------------------------------------------------- */
/*                                Cache Module                                */
/* -------------------------------------------------------------------------- */
Future<void> initCacheModule() async {
  final sharedPref = await SharedPreferences.getInstance();
  instance.registerLazySingleton<SharedPreferences>(() => sharedPref);
  instance.registerLazySingleton<AppPreferences>(
      () => AppPreferences(instance<SharedPreferences>()));
}

/* -------------------------------------------------------------------------- */
/*                            System LookUp Module                            */
/* -------------------------------------------------------------------------- */
Future<void> initSystemLookUpModule() async {
  final String response =
      await rootBundle.loadString('assets/lookup/lookup.json');

  SystemLookUp lockUp = await Isolate.run<SystemLookUp>(() {
    final data = json.decode(response);
    return SystemLookUp.fromJson(data);
  });

  instance.registerLazySingleton<SystemLookUp>(() => lockUp);
}

/* -------------------------------------------------------------------------- */
/*                               Services Module                              */
/* -------------------------------------------------------------------------- */
Future<void> initAppServicesModule() async {
  // /* ---------------------------- Location Service ---------------------------- */
  // instance.registerLazySingleton<LocationManager>(() => LocationManager());
  // /* ---------------------------- Audio Service ---------------------------- */
  // instance.registerLazySingleton<AppAudioManager>(
  //     () => AppAudioManager(AudioPlayer()));
  /* --------------------------- File Picker Service -------------------------- */
  instance.registerLazySingleton<AppFilePicker>(
      () => AppFilePicker(FilePicker.platform));
}

/* -------------------------------------------------------------------------- */
/*                           System Services Module                           */
/* -------------------------------------------------------------------------- */
initSystemServicesModule() {
  if (!instance.isRegistered<SystemServicesUseCase>()) {
    instance.registerLazySingleton<SystemServicesUseCase>(
        () => SystemServicesUseCase(instance()));
  }
  if (!instance.isRegistered<CreateServiceUseCase>()) {
    instance.registerLazySingleton<CreateServiceUseCase>(
        () => CreateServiceUseCase(instance()));
  }
  if (!instance.isRegistered<UpdateServiceUseCase>()) {
    instance.registerLazySingleton<UpdateServiceUseCase>(
        () => UpdateServiceUseCase(instance()));
  }
  if (!instance.isRegistered<ServiceRootoshUseCase>()) {
    instance.registerLazySingleton<ServiceRootoshUseCase>(
        () => ServiceRootoshUseCase(instance()));
  }
}

/* -------------------------------------------------------------------------- */
/*                              Employees Module                              */
/* -------------------------------------------------------------------------- */
initEmployeesModule() {
  if (!instance.isRegistered<EmployeesUseCase>()) {
    instance.registerLazySingleton<EmployeesUseCase>(
        () => EmployeesUseCase(instance()));
  }
  if (!instance.isRegistered<EmployeeProfileUseCase>()) {
    instance.registerLazySingleton<EmployeeProfileUseCase>(
        () => EmployeeProfileUseCase(instance()));
  }
  if (!instance.isRegistered<ArtistCommentsUseCase>()) {
    instance.registerLazySingleton<ArtistCommentsUseCase>(
        () => ArtistCommentsUseCase(instance()));
  }
  if (!instance.isRegistered<MyReviewsUseCase>()) {
    instance.registerLazySingleton<MyReviewsUseCase>(
        () => MyReviewsUseCase(instance()));
  }
  if (!instance.isRegistered<TopArtistsUseCase>()) {
    instance.registerLazySingleton<TopArtistsUseCase>(
        () => TopArtistsUseCase(instance()));
  }
  if (!instance.isRegistered<CreateEmployeeUseCase>()) {
    instance.registerLazySingleton<CreateEmployeeUseCase>(
        () => CreateEmployeeUseCase(instance()));
  }
  if (!instance.isRegistered<UpdateEmployeeUseCase>()) {
    instance.registerLazySingleton<UpdateEmployeeUseCase>(
        () => UpdateEmployeeUseCase(instance()));
  }

  /* -------------------------------------------------------------------------- */
  /*                                    Types                                   */
  /* -------------------------------------------------------------------------- */
  if (!instance.isRegistered<EmployeeTypesUseCase>()) {
    instance.registerLazySingleton<EmployeeTypesUseCase>(
        () => EmployeeTypesUseCase(instance()));
  }
  if (!instance.isRegistered<CreateEmployeeTypeUseCase>()) {
    instance.registerLazySingleton<CreateEmployeeTypeUseCase>(
        () => CreateEmployeeTypeUseCase(instance()));
  }
  if (!instance.isRegistered<EditEmployeeTypeUseCase>()) {
    instance.registerLazySingleton<EditEmployeeTypeUseCase>(
        () => EditEmployeeTypeUseCase(instance()));
  }
  if (!instance.isRegistered<DeleteEmployeeTypeUseCase>()) {
    instance.registerLazySingleton<DeleteEmployeeTypeUseCase>(
        () => DeleteEmployeeTypeUseCase(instance()));
  }

  /* -------------------------------------------------------------------------- */
  /*                                  Positions                                 */
  /* -------------------------------------------------------------------------- */
  if (!instance.isRegistered<EmployeePositionsUseCase>()) {
    instance.registerLazySingleton<EmployeePositionsUseCase>(
        () => EmployeePositionsUseCase(instance()));
  }
  if (!instance.isRegistered<CreateEmployeePositionUseCase>()) {
    instance.registerLazySingleton<CreateEmployeePositionUseCase>(
        () => CreateEmployeePositionUseCase(instance()));
  }
  if (!instance.isRegistered<EditEmployeePositionUseCase>()) {
    instance.registerLazySingleton<EditEmployeePositionUseCase>(
        () => EditEmployeePositionUseCase(instance()));
  }
  if (!instance.isRegistered<DeleteEmployeePositionUseCase>()) {
    instance.registerLazySingleton<DeleteEmployeePositionUseCase>(
        () => DeleteEmployeePositionUseCase(instance()));
  }
}

/* -------------------------------------------------------------------------- */
/*                                Reservations                                */
/* -------------------------------------------------------------------------- */
initReservationsModule() {
  initPaymentMethodsModule();
  initReceiptModule();
  initCouponModule();

  if (!instance.isRegistered<ReservationsUseCase>()) {
    instance.registerLazySingleton<ReservationsUseCase>(
        () => ReservationsUseCase(instance()));
  }
  if (!instance.isRegistered<OrderActionHistoryUseCase>()) {
    instance.registerLazySingleton<OrderActionHistoryUseCase>(
        () => OrderActionHistoryUseCase(instance()));
  }
  if (!instance.isRegistered<OrdersUseCase>()) {
    instance.registerLazySingleton<OrdersUseCase>(
      () => OrdersUseCase(instance()),
    );
  }
  if (!instance.isRegistered<RefundedOrdersUseCase>()) {
    instance.registerLazySingleton<RefundedOrdersUseCase>(
      () => RefundedOrdersUseCase(instance()),
    );
  }
  if (!instance.isRegistered<OrdersByEmployeeUseCase>()) {
    instance.registerLazySingleton<OrdersByEmployeeUseCase>(
      () => OrdersByEmployeeUseCase(instance()),
    );
  }

  if (!instance.isRegistered<ServicesReportUseCase>()) {
    instance.registerLazySingleton<ServicesReportUseCase>(
      () => ServicesReportUseCase(instance()),
    );
  }
  if (!instance.isRegistered<PaymentGetawayReportUseCase>()) {
    instance.registerLazySingleton<PaymentGetawayReportUseCase>(
      () => PaymentGetawayReportUseCase(instance()),
    );
  }
  if (!instance.isRegistered<OrderDetailsUseCase>()) {
    instance.registerLazySingleton<OrderDetailsUseCase>(
      () => OrderDetailsUseCase(instance()),
    );
  }
  if (!instance.isRegistered<EmployeeOrderReportUseCase>()) {
    instance.registerLazySingleton<EmployeeOrderReportUseCase>(
      () => EmployeeOrderReportUseCase(instance()),
    );
  }
  if (!instance.isRegistered<CurrentEmployeeOrdersReportUseCase>()) {
    instance.registerLazySingleton<CurrentEmployeeOrdersReportUseCase>(
      () => CurrentEmployeeOrdersReportUseCase(instance()),
    );
  }
  if (!instance.isRegistered<ChangeOrderDateTime>()) {
    instance.registerLazySingleton<ChangeOrderDateTime>(
      () => ChangeOrderDateTime(instance()),
    );
  }
  if (!instance.isRegistered<ChangeOrderBranchUseCase>()) {
    instance.registerLazySingleton<ChangeOrderBranchUseCase>(
      () => ChangeOrderBranchUseCase(instance()),
    );
  }
  if (!instance.isRegistered<ChangeRootoshOrderTimeUseCase>()) {
    instance.registerLazySingleton<ChangeRootoshOrderTimeUseCase>(
      () => ChangeRootoshOrderTimeUseCase(instance()),
    );
  }
  if (!instance.isRegistered<AssignOrderUseCase>()) {
    instance.registerLazySingleton<AssignOrderUseCase>(
        () => AssignOrderUseCase(instance()));
  }
  if (!instance.isRegistered<AddOrderCommentUseCase>()) {
    instance.registerLazySingleton<AddOrderCommentUseCase>(
        () => AddOrderCommentUseCase(instance()));
  }
  if (!instance.isRegistered<OrderReviewUseCase>()) {
    instance.registerLazySingleton<OrderReviewUseCase>(
        () => OrderReviewUseCase(instance()));
  }
  if (!instance.isRegistered<FirstTimeOrderUseCase>()) {
    instance.registerLazySingleton<FirstTimeOrderUseCase>(
        () => FirstTimeOrderUseCase(instance()));
  }
  if (!instance.isRegistered<CancelCouponUseCase>()) {
    instance.registerLazySingleton<CancelCouponUseCase>(
        () => CancelCouponUseCase(instance()));
  }
  if (!instance.isRegistered<ChangeOrderStatusUseCase>()) {
    instance.registerLazySingleton<ChangeOrderStatusUseCase>(
        () => ChangeOrderStatusUseCase(instance()));
  }
  if (!instance.isRegistered<RefundOrderUseCase>()) {
    instance.registerLazySingleton<RefundOrderUseCase>(
        () => RefundOrderUseCase(instance()));
  }
  if (!instance.isRegistered<ChangeOrderPaymentStatusUseCase>()) {
    instance.registerLazySingleton<ChangeOrderPaymentStatusUseCase>(
        () => ChangeOrderPaymentStatusUseCase(instance()));
  }
  if (!instance.isRegistered<ReviewCommentUseCase>()) {
    instance.registerLazySingleton<ReviewCommentUseCase>(
        () => ReviewCommentUseCase(instance()));
  }
  if (!instance.isRegistered<ArtistOrdersUseCase>()) {
    instance.registerLazySingleton<ArtistOrdersUseCase>(
        () => ArtistOrdersUseCase(instance()));
  }
  if (!instance.isRegistered<OrderCommentUseCase>()) {
    instance.registerLazySingleton<OrderCommentUseCase>(
        () => OrderCommentUseCase(instance()));
  }
  if (!instance.isRegistered<CreateReservationUseCase>()) {
    instance.registerLazySingleton<CreateReservationUseCase>(
        () => CreateReservationUseCase(instance()));
  }

  if (!instance.isRegistered<CreateCustomerUseCase>()) {
    instance.registerLazySingleton<CreateCustomerUseCase>(
        () => CreateCustomerUseCase(instance()));
  }
  if (!instance.isRegistered<CustomerCommentsUseCase>()) {
    instance.registerLazySingleton<CustomerCommentsUseCase>(
        () => CustomerCommentsUseCase(instance()));
  }
  if (!instance.isRegistered<GetCustomerUseCase>()) {
    instance.registerLazySingleton<GetCustomerUseCase>(
        () => GetCustomerUseCase(instance()));
  }
  if (!instance.isRegistered<CustomersUseCase>()) {
    instance.registerLazySingleton<CustomersUseCase>(
        () => CustomersUseCase(instance()));
  }
}

/* -------------------------------------------------------------------------- */
/*                                  Branches                                  */
/* -------------------------------------------------------------------------- */
initBranchesModule() {
  if (!instance.isRegistered<SearchFilterUseCase>()) {
    instance.registerLazySingleton<SearchFilterUseCase>(
        () => SearchFilterUseCase(instance()));
  }
  if (!instance.isRegistered<BranchesUseCase>()) {
    instance.registerLazySingleton<BranchesUseCase>(
        () => BranchesUseCase(instance()));
  }

  if (!instance.isRegistered<CreateBranchUseCase>()) {
    instance.registerLazySingleton<CreateBranchUseCase>(
        () => CreateBranchUseCase(instance()));
  }

  if (!instance.isRegistered<EditBranchUseCase>()) {
    instance.registerLazySingleton<EditBranchUseCase>(
        () => EditBranchUseCase(instance()));
  }

  if (!instance.isRegistered<AddBranchTimeFrameUseCase>()) {
    instance.registerLazySingleton<AddBranchTimeFrameUseCase>(
        () => AddBranchTimeFrameUseCase(instance()));
  }
  if (!instance.isRegistered<EditBranchTimeFrameUseCase>()) {
    instance.registerLazySingleton<EditBranchTimeFrameUseCase>(
        () => EditBranchTimeFrameUseCase(instance()));
  }
  if (!instance.isRegistered<BranchesCalendarUseCase>()) {
    instance.registerLazySingleton<BranchesCalendarUseCase>(
        () => BranchesCalendarUseCase(instance()));
  }
  if (!instance.isRegistered<GetBranchTimeFramesUseCase>()) {
    instance.registerLazySingleton<GetBranchTimeFramesUseCase>(
        () => GetBranchTimeFramesUseCase(instance()));
  }
  if (!instance.isRegistered<BranchNearestSlotUseCase>()) {
    instance.registerLazySingleton<BranchNearestSlotUseCase>(
        () => BranchNearestSlotUseCase(instance()));
  }
  if (!instance.isRegistered<BranchAvailableTimeSlotsUseCase>()) {
    instance.registerLazySingleton<BranchAvailableTimeSlotsUseCase>(
        () => BranchAvailableTimeSlotsUseCase(instance()));
  }
}

/* -------------------------------------------------------------------------- */
/*                                   Offers                                   */
/* -------------------------------------------------------------------------- */
initOffersModule() {
  initBranchesModule();
  initSystemServicesModule();
  /* --------------------------------- Offers --------------------------------- */
  if (!instance.isRegistered<OffersUseCase>()) {
    instance.registerLazySingleton<OffersUseCase>(
      () => OffersUseCase(instance()),
    );
  }
  if (!instance.isRegistered<CreateOfferUseCase>()) {
    instance.registerLazySingleton<CreateOfferUseCase>(
      () => CreateOfferUseCase(instance()),
    );
  }
  if (!instance.isRegistered<ActiveOffersUseCase>()) {
    instance.registerLazySingleton<ActiveOffersUseCase>(
      () => ActiveOffersUseCase(instance()),
    );
  }
  if (!instance.isRegistered<DeleteOfferUseCase>()) {
    instance.registerLazySingleton<DeleteOfferUseCase>(
      () => DeleteOfferUseCase(instance()),
    );
  }
  if (!instance.isRegistered<UpdateOfferUseCase>()) {
    instance.registerLazySingleton<UpdateOfferUseCase>(
      () => UpdateOfferUseCase(instance()),
    );
  }
  if (!instance.isRegistered<UpdateOfferActiveUseCase>()) {
    instance.registerLazySingleton<UpdateOfferActiveUseCase>(
      () => UpdateOfferActiveUseCase(instance()),
    );
  }
  /* ----------------------------- Sharable Offer ----------------------------- */
  if (!instance.isRegistered<SharableOffersUseCase>()) {
    instance.registerLazySingleton<SharableOffersUseCase>(
      () => SharableOffersUseCase(instance()),
    );
  }
  if (!instance.isRegistered<CreateSharableOfferUseCase>()) {
    instance.registerLazySingleton<CreateSharableOfferUseCase>(
      () => CreateSharableOfferUseCase(instance()),
    );
  }
  if (!instance.isRegistered<ActiveSharableOffersUseCase>()) {
    instance.registerLazySingleton<ActiveSharableOffersUseCase>(
      () => ActiveSharableOffersUseCase(instance()),
    );
  }
  if (!instance.isRegistered<DeleteSharableOfferUseCase>()) {
    instance.registerLazySingleton<DeleteSharableOfferUseCase>(
      () => DeleteSharableOfferUseCase(instance()),
    );
  }
  if (!instance.isRegistered<UpdateSharableOfferUseCase>()) {
    instance.registerLazySingleton<UpdateSharableOfferUseCase>(
      () => UpdateSharableOfferUseCase(instance()),
    );
  }
  if (!instance.isRegistered<UpdateSharableOfferActiveUseCase>()) {
    instance.registerLazySingleton<UpdateSharableOfferActiveUseCase>(
      () => UpdateSharableOfferActiveUseCase(instance()),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                               Rootosh Module                               */
/* -------------------------------------------------------------------------- */
initRootoshModule() {
  if (!instance.isRegistered<RootoshUseCase>()) {
    instance.registerLazySingleton<RootoshUseCase>(
      () => RootoshUseCase(instance()),
    );
  }
  if (!instance.isRegistered<CreateRootoshUseCase>()) {
    instance.registerLazySingleton<CreateRootoshUseCase>(
      () => CreateRootoshUseCase(instance()),
    );
  }
  if (!instance.isRegistered<DeleteRootoshUseCase>()) {
    instance.registerLazySingleton<DeleteRootoshUseCase>(
      () => DeleteRootoshUseCase(instance()),
    );
  }
  if (!instance.isRegistered<UpdateRootoshUseCase>()) {
    instance.registerLazySingleton<UpdateRootoshUseCase>(
      () => UpdateRootoshUseCase(instance()),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                             Paymet types Module                            */
/* -------------------------------------------------------------------------- */
initPaymentMethodsModule() {
  if (!instance.isRegistered<PaymentMethodsUseCase>()) {
    instance.registerLazySingleton<PaymentMethodsUseCase>(
      () => PaymentMethodsUseCase(instance()),
    );
  }
  if (!instance.isRegistered<CreatePaymentMethodUseCase>()) {
    instance.registerLazySingleton<CreatePaymentMethodUseCase>(
      () => CreatePaymentMethodUseCase(instance()),
    );
  }
  if (!instance.isRegistered<EditPaymentMethodUseCase>()) {
    instance.registerLazySingleton<EditPaymentMethodUseCase>(
      () => EditPaymentMethodUseCase(instance()),
    );
  }
  if (!instance.isRegistered<DeletePaymentMethodUseCase>()) {
    instance.registerLazySingleton<DeletePaymentMethodUseCase>(
      () => DeletePaymentMethodUseCase(instance()),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                                   Reports                                  */
/* -------------------------------------------------------------------------- */
initReportsModule() {
  if (!instance.isRegistered<OrdersReportUseCase>()) {
    instance.registerLazySingleton<OrdersReportUseCase>(
      () => OrdersReportUseCase(instance()),
    );
  }
  if (!instance.isRegistered<TopReservationsUseCase>()) {
    instance.registerLazySingleton<TopReservationsUseCase>(
      () => TopReservationsUseCase(instance()),
    );
  }
  if (!instance.isRegistered<BranchsCountUseCase>()) {
    instance.registerLazySingleton<BranchsCountUseCase>(
      () => BranchsCountUseCase(instance()),
    );
  }
  if (!instance.isRegistered<CustomerCountUseCase>()) {
    instance.registerLazySingleton<CustomerCountUseCase>(
      () => CustomerCountUseCase(instance()),
    );
  }
  if (!instance.isRegistered<OrdersFinancialsUseCase>()) {
    instance.registerLazySingleton<OrdersFinancialsUseCase>(
      () => OrdersFinancialsUseCase(instance()),
    );
  }
  if (!instance.isRegistered<ReceiptsUseCase>()) {
    instance.registerLazySingleton<ReceiptsUseCase>(
      () => ReceiptsUseCase(instance()),
    );
  }
  if (!instance.isRegistered<EmployeeCountUseCase>()) {
    instance.registerLazySingleton<EmployeeCountUseCase>(
      () => EmployeeCountUseCase(instance()),
    );
  }
  if (!instance.isRegistered<ServiceCountUseCase>()) {
    instance.registerLazySingleton<ServiceCountUseCase>(
      () => ServiceCountUseCase(instance()),
    );
  }

  if (!instance.isRegistered<HomeAnalysisUseCase>()) {
    instance.registerLazySingleton<HomeAnalysisUseCase>(
      () => HomeAnalysisUseCase(instance()),
    );
  }
  if (!instance.isRegistered<AdminReportUseCase>()) {
    instance.registerLazySingleton<AdminReportUseCase>(
      () => AdminReportUseCase(instance()),
    );
  }
  if (!instance.isRegistered<ServicesReportsUseCase>()) {
    instance.registerLazySingleton<ServicesReportsUseCase>(
      () => ServicesReportsUseCase(instance()),
    );
  }
  if (!instance.isRegistered<BranchesReportUseCase>()) {
    instance.registerLazySingleton<BranchesReportUseCase>(
      () => BranchesReportUseCase(instance()),
    );
  }
  if (!instance.isRegistered<OffersReportUseCase>()) {
    instance.registerLazySingleton<OffersReportUseCase>(
      () => OffersReportUseCase(instance()),
    );
  }
  if (!instance.isRegistered<SharableOffersReportUseCase>()) {
    instance.registerLazySingleton<SharableOffersReportUseCase>(
      () => SharableOffersReportUseCase(instance()),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                               Receipt Module                               */
/* -------------------------------------------------------------------------- */
initReceiptModule() {
  if (!instance.isRegistered<CreateReservationReceiptUseCase>()) {
    instance.registerLazySingleton<CreateReservationReceiptUseCase>(
      () => CreateReservationReceiptUseCase(instance()),
    );
  }
  if (!instance.isRegistered<ReservationReceiptUseCase>()) {
    instance.registerLazySingleton<ReservationReceiptUseCase>(
      () => ReservationReceiptUseCase(instance()),
    );
  }
  if (!instance.isRegistered<ReservationRefundReceiptUseCase>()) {
    instance.registerLazySingleton<ReservationRefundReceiptUseCase>(
      () => ReservationRefundReceiptUseCase(instance()),
    );
  }
}

/* -------------------------------------------------------------------------- */
/*                        INitialize Gift Coupon Module                       */
/* -------------------------------------------------------------------------- */
initCouponModule() {
  if (!instance.isRegistered<CreateGiftCouponUseCase>()) {
    instance.registerLazySingleton<CreateGiftCouponUseCase>(
      () => CreateGiftCouponUseCase(instance()),
    );
  }
  if (!instance.isRegistered<UpdateCouponUseCase>()) {
    instance.registerLazySingleton<UpdateCouponUseCase>(
      () => UpdateCouponUseCase(instance()),
    );
  }
  if (!instance.isRegistered<CouponByIdUseCase>()) {
    instance.registerLazySingleton<CouponByIdUseCase>(
      () => CouponByIdUseCase(instance()),
    );
  }
  if (!instance.isRegistered<CouponByCodeUseCase>()) {
    instance.registerLazySingleton<CouponByCodeUseCase>(
      () => CouponByCodeUseCase(instance()),
    );
  }
}
