import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:retrofit/retrofit.dart';

import '../../response/backend_responses/backend_responses.dart';
import '../request/backend/requests.dart';

part 'app_api.g.dart';

@RestApi()
abstract class AppServiceClient {
  factory AppServiceClient(Dio dio, {String? baseUrl}) {
    baseUrl = baseUrl ??
        dotenv.get('BASE_URL'); // Use a fallback or ensure it's initialized

    return _AppServiceClient(dio, baseUrl: baseUrl);
  }
  /* -------------------------------------------------------------------------- */
  /* Login                                     */
  /* -------------------------------------------------------------------------- */
  @POST(ApiEndPoints.login)
  Future<AuthenticationResponse> login(@Body() LoginRequest request);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.getProfile)
  Future<EmployeeResponse> getProfile();

  /* -------------------------------------------------------------------------- */
  /* Forget Passwrod                              */
  /* -------------------------------------------------------------------------- */
  @POST(ApiEndPoints.forgetPassword)
  Future<ForgetPasswordResponse> forgetPassword(@Field() String email);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.verifyOtp)
  Future<dynamic> verifyOtp(
    @Query("resettoken") String token,
    @Query("otp") String otp,
  );
  /* ------------------------------------ - ----------------------------------- */
  @POST(ApiEndPoints.resetPassword)
  Future<dynamic> resetPassword(
    @Query("resettoken") String token,
    @Field("newPassword") String newPassword,
  );
  /* -------------------------------------------------------------------------- */
  /* Signup                                  */
  /* -------------------------------------------------------------------------- */
  @POST(ApiEndPoints.signup)
  Future<dynamic> signup(@Body() RegisterRequest request);

  /* -------------------------------------------------------------------------- */
  /* Branches                                  */
  /* -------------------------------------------------------------------------- */
  @GET(ApiEndPoints.branches)
  Future<PaginationResponse> getBranches(@Queries() PaginationRequest reuest);

  /* ------------------------------------ - ----------------------------------- */
  @POST("branch")
  @MultiPart()
  Future<BranchResponse> createBranch(
    @Part() String name,
    @Part() String location,
    @Part(name: "image") MultipartFile image,
  );
  /* ------------------------------------ - ----------------------------------- */
  @PUT("${ApiEndPoints.branch}/{id}")
  @MultiPart()
  Future<BranchResponse> editBranch(
    @Path("id") String branch,
    @Part() String name,
    @Part() String location,
    @Part(name: "image") MultipartFile? image,
  );

  /* ------------------------------------ - ----------------------------------- */
  @DELETE("${ApiEndPoints.branch}/{id}")
  Future<void> deleteBranch(@Path("id") String id);

  /* ------------------------------------ - ----------------------------------- */
  @PATCH("${ApiEndPoints.branch}/{id}/active")
  Future<void> updateBranchActive(
    @Path("id") String id,
    @Field("isActive") bool isActive,
  );

  /* ------------------------------------ - ----------------------------------- */
  @GET("${ApiEndPoints.branch}/trash")
  Future<List<BranchResponse>> getDeletedBranches();

  /* ------------------------------------ - ----------------------------------- */
  @PATCH("${ApiEndPoints.branch}/{id}/restore")
  Future<BranchResponse> restoreBranch(@Path("id") String id);

  /* ------------------------------------ - ----------------------------------- */
  @DELETE("${ApiEndPoints.branch}/{id}/force")
  Future<void> hardDeleteBranch(@Path("id") String id);

  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.branchCalender)
  Future<PaginationResponse> getBranchCalender(
      @Queries() PaginationRequest request);

  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.branchTimeFrame)
  Future<List<BranchWorkingDayResponse>> getBranchTimeFrame(
      @Query("branchId") String id, 
      @Query("timezone") String timeZoneName,
      );
  /* ------------------------------------ - ----------------------------------- */
  @POST("${ApiEndPoints.branchTimeFrame}/{id}")
  Future<List<BranchWorkingDayResponse>> createBranchTimeFrame(
    @Path("id") String id,
    @Body() List<BranchTimeFrameRequest> request,
  );
  /* ------------------------------------ - ----------------------------------- */
  @POST("${ApiEndPoints.branchTimeFrame}/{id}")
  Future<dynamic> editBranchTimeFrame(
    @Path("id") String id,
    @Body() BranchTimeFrameRequest request,
  );
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.branchNearestTimeSlot)
  Future<TimeSlotResponse> branchNearestTimeSlot(
    @Query("services") String? services,
    @Query("rootosh") String? rootosh,
    @Query("branch") String branch,

  );
  /* ------------------------------------ - ----------------------------------- */
  @GET("${ApiEndPoints.branchAvailableTime}/{id}")
  Future<List<TimeSlotResponse>> branchAvailableTime(
    @Path("id") String id,
    @Query("year") int year,
    @Query("month") int month,
    @Query("day") int day,
    @Query("duration") int duration,
    @Query("timezone") String timeZoneName,

  );

  /* -------------------------------------------------------------------------- */
  /* Payment Methods                              */
  /* -------------------------------------------------------------------------- */
  @GET(ApiEndPoints.paymentMethods)
  Future<List<PaymentMethodResponse>> paymentMethods();
  /* ------------------------------------ - ----------------------------------- */
  @POST(ApiEndPoints.paymentMethods)
  @MultiPart()
  Future<PaymentMethodResponse> createPaymentMethod(
    @Part(name: "methodArabic") String arabicName,
    @Part(name: "methodEnglish") String englishName,
    @Part(name: "image") MultipartFile image,
  );
  /* ------------------------------------ - ----------------------------------- */
  @PUT("${ApiEndPoints.paymentMethods}/{id}")
  @MultiPart()
  Future<PaymentMethodResponse> updatePaymentMethod(
    @Path("id") String id,
    @Part(name: "methodArabic") String arabicName,
    @Part(name: "methodEnglish") String englishName,
    @Part(name: "image") MultipartFile? image,
  );
  /* ------------------------------------ - ----------------------------------- */
  @DELETE("${ApiEndPoints.paymentMethods}/{id}")
  Future<dynamic> deletePaymentMethod(@Path("id") String id);
  /* -------------------------------------------------------------------------- */
  /* Services                                  */
  /* -------------------------------------------------------------------------- */
  @GET(ApiEndPoints.getServices)
  Future<PaginationResponse> getServices(@Queries() PaginationRequest reuest);

  /* ------------------------------------ - ----------------------------------- */
  @POST(ApiEndPoints.services)
  @MultiPart()
  Future<ServiceResponse> createService(
    @Part(name: "arabic_Name") String arabicName,
    @Part(name: "english_Name") String englishName,
    @Part(name: "duration_Mins") int durationMins,
    @Part(name: "rootosh_Number") int rootoshNumber,
    @Part(name: "months_To_Expire") int monthsToExpire,
    @Part() double price,
    @Part(name: "image") MultipartFile? image,
  );
  /* ------------------------------------ - ----------------------------------- */
  @PUT("${ApiEndPoints.services}/{id}")
  @MultiPart()
  Future<ServiceResponse> updateService(
    @Path("id") String id,
    @Part(name: "arabic_Name") String arabicName,
    @Part(name: "english_Name") String englishName,
    @Part(name: "duration_Mins") int durationMins,
    @Part(name: "rootosh_Number") int rootoshNumber,
    @Part(name: "months_To_Expire") int monthsToExpire,
    @Part() double price,
    @Part(name: "image") MultipartFile? image,
  );

  /* ------------------------------------ - ----------------------------------- */
  @DELETE("${ApiEndPoints.services}/{id}")
  Future<void> deleteService(@Path("id") String id);

  /* ------------------------------------ - ----------------------------------- */
  @PATCH("${ApiEndPoints.services}/{id}/toggle")
  Future<void> updateServiceActive(
    @Path("id") String id,
    @Field("isActive") bool isActive,
  );

  /* ------------------------------------ - ----------------------------------- */
  @GET("${ApiEndPoints.services}/trash")
  Future<List<ServiceResponse>> getDeletedServices();

  /* ------------------------------------ - ----------------------------------- */
  @PATCH("${ApiEndPoints.services}/{id}/restore")
  Future<ServiceResponse> restoreService(@Path("id") String id);

  /* ------------------------------------ - ----------------------------------- */
  @DELETE("${ApiEndPoints.services}/{id}/force")
  Future<void> hardDeleteService(@Path("id") String id);

  /* -------------------------------------------------------------------------- */
  /* Employees Types                              */
  /* -------------------------------------------------------------------------- */
  @GET(ApiEndPoints.employeesTypes)
  Future<List<EmployeeTypeResponse>> getEmployeesTypes(
    @Queries() PaginationRequest reuest,
  );
  /* ------------------------------------ - ----------------------------------- */
  @POST(ApiEndPoints.employeesTypes)
  Future<EmployeeTypeResponse> createEmployeeType(
    @Body() EmployeeTypeRequest request,
  );
  /* ------------------------------------ - ----------------------------------- */
  @PUT("${ApiEndPoints.employeesTypes}/{id}")
  Future<EmployeeTypeResponse> updateEmployeeType(
    @Path("id") String id,
    @Body() EmployeeTypeRequest request,
  );
  /* ------------------------------------ - ----------------------------------- */
  @DELETE("${ApiEndPoints.employeesTypes}/{id}")
  Future<dynamic> deleteEmployeeType(@Path("id") String id);

  /* -------------------------------------------------------------------------- */
  /* Positions                                 */
  /* -------------------------------------------------------------------------- */
  @GET(ApiEndPoints.positions)
  Future<List<EmployeePositionResponse>> getEmployeesPositions(
    @Queries() PaginationRequest reuest,
  );
  /* ------------------------------------ - ----------------------------------- */
  @POST(ApiEndPoints.positions)
  Future<EmployeePositionResponse> createEmployeePosition(
    @Body() EmployeePositionRequest request,
  );
  /* ------------------------------------ - ----------------------------------- */
  @PUT("${ApiEndPoints.positions}/{id}")
  Future<EmployeePositionResponse> updateEmployeePosition(
    @Path("id") String id,
    @Body() EmployeePositionRequest request,
  );
  /* ------------------------------------ - ----------------------------------- */
  @DELETE("${ApiEndPoints.positions}/{id}")
  Future<dynamic> deleteEmployeePosition(@Path("id") String id);

  /* -------------------------------------------------------------------------- */
  /* Employees                                 */
  /* -------------------------------------------------------------------------- */
  @GET(ApiEndPoints.employees)
  Future<PaginationResponse> getEmployees(@Queries() PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.topArtists)
  Future<List<EmployeeResponse>> getTopArtists(
      @Queries() PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @POST(ApiEndPoints.employees)
  @MultiPart()
  Future<EmployeeResponse> createEmployee(
    @Part(name: "arabic_Name") String arabicName,
    @Part(name: "english_Name") String englishName,
    @Part(name: "branchId") String branch,
    @Part(name: "position") String position,
    @Part(name: "employeeType") String employeeType,
    @Part(name: "email") String email,
    @Part(name: "countryCode") String countryCode,
    @Part(name: "phoneNumber") String phone,
    @Part(name: "password") String password,
    @Part(name: "available") String available,
    @Part(name: "workingHours") int workingHours,
    @Part(name: "image") MultipartFile image,
  );
  /* ------------------------------------ - ----------------------------------- */
  @DELETE("${ApiEndPoints.employees}/{id}")
  Future<void> deleteEmployee(@Path("id") String id);

  /* ------------------------------------ - ----------------------------------- */
  @PATCH("${ApiEndPoints.employees}/{id}/toggle")
  Future<void> updateEmployeeActive(
    @Path("id") String id,
    @Field("isActive") bool isActive,
  );

  /* ------------------------------------ - ----------------------------------- */
  @GET("${ApiEndPoints.employees}/trash")
  Future<List<EmployeeResponse>> getDeletedEmployees();

  /* ------------------------------------ - ----------------------------------- */
  @PATCH("${ApiEndPoints.employees}/{id}/restore")
  Future<EmployeeResponse> restoreEmployee(@Path("id") String id);

  /* ------------------------------------ - ----------------------------------- */
  @DELETE("${ApiEndPoints.employees}/{id}/force")
  Future<void> hardDeleteEmployee(@Path("id") String id);

  /* ------------------------------------ - ----------------------------------- */
  @PUT("${ApiEndPoints.employees}/{id}")
  @MultiPart()
  Future<EmployeeResponse> updateEmployee(
    @Path("id") String id,
    @Part(name: "arabic_Name") String arabicName,
    @Part(name: "english_Name") String englishName,
    @Part(name: "branchId") String branch,
    @Part(name: "position") String position,
    @Part(name: "employeeType") String employeeType,
    @Part(name: "email") String email,
    @Part(name: "countryCode") String countryCode,
    @Part(name: "phoneNumber") String phone,
    @Part(name: "password") String? password,
    @Part(name: "available") String available,
    @Part(name: "workingHours") int workingHours,
    @Part(name: "image") MultipartFile? image,
  );
  /* -------------------------------------------------------------------------- */
  /* Offers                                  */
  /* -------------------------------------------------------------------------- */
  @GET(ApiEndPoints.offers)
  Future<PaginationResponse> getOffers(@Queries() PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.getActiveOffers)
  Future<List<OfferResponse>> activeOffers(
    @Query("branchId") String branch,
  );
  /* ------------------------------------ - ----------------------------------- */
  @POST(ApiEndPoints.offers)
  Future<OfferResponse> createOffer(@Body() OfferRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @PUT("${ApiEndPoints.offers}/{id}")
  Future<OfferResponse> updateOffer(
    @Path() String id,
    @Body() OfferRequest reuest,
  );
  /* ------------------------------------ - ----------------------------------- */
  @DELETE("${ApiEndPoints.offers}/{id}")
  Future<void> deleteOffer(@Path("id") String id);
  /* ------------------------------------ - ----------------------------------- */
  @PUT("${ApiEndPoints.updateOfferActive}/{id}")
  Future<OfferResponse> updateOfferActive(
    @Path("id") String id,
    @Field("isActive") bool isActive,
  );
  /* -------------------------------------------------------------------------- */
  /* Sharable Offers                              */
  /* -------------------------------------------------------------------------- */
  @GET(ApiEndPoints.sharableOffers)
  Future<List<OfferResponse>> getSharableOffers(
      @Queries() PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.getActiveSharableOffers)
  Future<List<OfferResponse>> getActiveSharableOffers(
    @Query("branchId") String branch,
  );
  /* ------------------------------------ - ----------------------------------- */
  @POST(ApiEndPoints.sharableOffers)
  Future<OfferResponse> createSharableOffer(@Body() OfferRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @PUT("${ApiEndPoints.sharableOffers}/{id}")
  Future<OfferResponse> updateSharableOffer(
    @Path() String id,
    @Body() OfferRequest reuest,
  );
  /* ------------------------------------ - ----------------------------------- */
  @DELETE("${ApiEndPoints.sharableOffers}/{id}")
  Future<void> deleteSharableOffer(@Path("id") String id);
  /* ------------------------------------ - ----------------------------------- */
  @PUT("${ApiEndPoints.updateSharableOfferActive}/{id}")
  Future<OfferResponse> updateSharableOfferActive(
    @Path("id") String id,
    @Field("isActive") bool isActive,
  );

  /* -------------------------------------------------------------------------- */
  /* Rootosh                                  */
  /* -------------------------------------------------------------------------- */
  @GET(ApiEndPoints.rootosh)
  Future<PaginationResponse> getRootosh(@Queries() PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @GET("${ApiEndPoints.serviceRootosh}/{id}")
  Future<List<RootoshResponse>> getServiceRootosh(@Path("id") String serviceId);
  /* ------------------------------------ - ----------------------------------- */
  @POST(ApiEndPoints.rootosh)
  Future<RootoshResponse> createRootosh(@Body() RootoshRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @PUT("${ApiEndPoints.rootosh}/{id}")
  Future<RootoshResponse> updateRootosh(
    @Path("id") String id,
    @Body() RootoshRequest reuest,
  );
  /* ------------------------------------ - ----------------------------------- */
  @DELETE("${ApiEndPoints.rootosh}/{id}")
  Future<void> deleteRootosh(@Path("/id") String id);

  /* -------------------------------------------------------------------------- */
  /* reservations                                */
  /* -------------------------------------------------------------------------- */
  @POST(ApiEndPoints.reservations)
  @MultiPart()
  Future<CreatedReservationResponse> createReservation(
    @Part(name: "branch") String branch,
    @Part(name: "day") String day,
    @Part(name: "offerId") String? offerId,
    @Part(name: "sharableOfferId") String? sharableOfferId,
    @Part(name: "couponCode") String? couponCode,
    @Part(name: "paymentId") String paymentId,
    @Part(name: "services") String? services,
    @Part(name: "rootosh") String? rootosh,
    @Part(name: "phone_Number") String phoneNumber,
    @Part(name: "deposit") double deposit,
    @Part(name: "customStartTime") String? customStartTime,
    @Part(name: "deposit_Content") MultipartFile? image,
    
  );
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.reservations)
  Future<PaginationResponse> getReservations(
      @Queries() PaginationRequest reuest);

  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.orders)
  Future<PaginationResponse> getOrders(@Queries() PaginationRequest reuest);

  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.ordersByEmployee)
  Future<PaginationResponse> getOrdersByEmployee(
    @Path("id") String id,
    @Queries() DateRangeRequest request,
  );

  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.getServicesReport)
  Future<PaginationResponse> getServicesReport(
    @Queries() PaginationRequest request,
  );
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.getPaymentGetawayReport)
  Future<PaginationResponse> getPaymentGetawayReport(
    @Queries() PaginationRequest request,
  );

  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.refundedOrders)
  Future<PaginationResponse> getRefundedOrders(
      @Queries() DateRangeRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @GET("order/{id}")
  Future<OrderResponse> getOrder(@Path("id") String id);

  @GET(ApiEndPoints.artistOrders)
  Future<PaginationResponse> getArtistOrders(
    @Queries() PaginationRequest reuest,
  );

  @GET("analysis/employee")
  Future<List<EmployeeOrdersResponse>> getEmployeeOrdersreport(
    @Queries() PaginationRequest reuest,
  );
  @GET("employee/count-order-profile")
  Future<List<EmployeeOrdersResponse>> getCurrentEmployeeOrdersreport(
    @Queries() PaginationRequest reuest,
  );
  /* ------------------------------------ - ----------------------------------- */
  @PATCH(ApiEndPoints.assignOrder)
  Future<void> assignOrder(
    @Query("orderId") String orderId,
    @Query("artistId") String artistId,
  );
  /* ------------------------------------ - ----------------------------------- */
  @PATCH("${ApiEndPoints.changeOrderStatus}/{id}")
  @MultiPart()
  Future<void> changeOrderStatus(
    @Path("id") String orderId,
    @Part(name: "OrderStatus") String status,
    @Part(name: "image") MultipartFile? image,
  );
  /* ------------------------------------ - ----------------------------------- */
  @PATCH("${ApiEndPoints.refundOrder}/{id}")
  @MultiPart()
  Future<OrderResponse> refundOrderStatus(
    @Path("id") String orderId,
    @Part(name: "refundAmount") String amount,
    @Part(name: "refundReason") String reason,
    @Part(name: "paymentId") String? paymentMethodId,
    @Part(name: "image") MultipartFile? image,
  );
  /* ------------------------------------ - ----------------------------------- */
  @PATCH("gift/coupon/cancel/{id}")
  Future<void> cancelCoupon(@Path("id") String orderId);
  /* ------------------------------------ - ----------------------------------- */
  @PATCH("${ApiEndPoints.changeOrderPaymentStatus}/{id}")
  @MultiPart()
  Future<void> changeOrderPaymentStatus(
    @Path("id") String orderId,
    @Part(name: "paymentStatus") String status,
    @Part(name: "paymentId") String paymentId,
    @Part(name: "image") MultipartFile? image,
  );
  /* ------------------------------------ - ----------------------------------- */
  @PUT("${ApiEndPoints.changeReservationTime}/{id}")
  Future<void> changeReservationTime(
    @Path("id") String reservationId,
    @Field("startTime") String dateTime,
  );
  /* ------------------------------------ - ----------------------------------- */
  @PATCH("${ApiEndPoints.changeReservationBranch}/{id}")
  Future<void> changeReservationBranch(
    @Path("id") String reservationId,
    @Field("branch") String branch,
    @Field("startTime") String startTime,
      @Field("day") String day,
  );
  /* ------------------------------------ - ----------------------------------- */
  @PUT("${ApiEndPoints.changeRootoshReservationTime}/{id}")
  Future<void> changeRootoshReservationTime(
    @Path("id") String reservationId,
    @Field("startTime") String dateTime,
  );
  /* ------------------------------------ - ----------------------------------- */
  @POST("${ApiEndPoints.addComment}/{id}")
  @MultiPart()
  Future<OrderCommentResponse> addComment(
    @Path("id") String orderId,
    @Part(name: "content") String content,
    @Part(name: "image") List<MultipartFile> images,
  );
  /* ------------------------------------ - ----------------------------------- */
  @GET("${ApiEndPoints.orderComment}/{id}")
  Future<OrderCommentResponse?> getOrderComment(@Path("id") String id);
  /* ------------------------------------ - ----------------------------------- */
  @POST(ApiEndPoints.addReview)
  Future<void> addReview(@Body() ReviewRequest request);
  /* ------------------------------------ - ----------------------------------- */
  @POST("${ApiEndPoints.firstTimeOrder}/{id}")
  Future<dynamic> firstTimeOrder(@Path("id") String id);
  /* ------------------------------------ - ----------------------------------- */
  @GET("${ApiEndPoints.orderReview}/{id}")
  Future<List<ReviewResponse>> orderReview(@Path("id") String id);

  /* -------------------------------------------------------------------------- */
  /* Customers                                 */
  /* -------------------------------------------------------------------------- */
  @POST(ApiEndPoints.createCustomer)
  Future<CustomerResponse> createCustomer(@Body() CutomerRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.getAllCustomers)
  Future<PaginationResponse> getAllCustomers(
      @Queries() PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  @GET("customer/search")
  Future<SearchFilterResponse> searchFilter(
      @Queries() PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  @GET("${ApiEndPoints.customerComments}/{id}")
  Future<PaginationResponse> customerComments(
    @Path() String id,
    @Queries() PaginationRequest request,
  );
  /* ------------------------------------ - ----------------------------------- */
  @GET("${ApiEndPoints.artistComments}/{id}")
  Future<PaginationResponse> artistComments(
    @Path() String id,
    @Queries() PaginationRequest request,
  );
  /* ------------------------------------ - ----------------------------------- */
  @GET("${ApiEndPoints.getCustomer}/{phone}")
  Future<CustomerResponse> getCustomer(@Path("phone") String phone);
  /* -------------------------------------------------------------------------- */
  /* Coupons                                  */
  /* -------------------------------------------------------------------------- */
  @POST(ApiEndPoints.giftCoupon)
  Future<GiftCouponResponse> createGiftCoupon(
    @Field() String orderId,
    @Field() String customerId,
  );
  /* ------------------------------------ - ----------------------------------- */
  @GET("${ApiEndPoints.giftCoupon}/{id}")
  Future<GiftCouponResponse> getGiftCoupon(@Path() String id);
  /* ------------------------------------ - ----------------------------------- */
  @PATCH("${ApiEndPoints.updateCouponServices}/{id}")
  Future<GiftCouponResponse> updateCouponServices(
    @Path() String id,
    @Field("serviceIds") List<String> services,
  );
  /* ------------------------------------ - ----------------------------------- */
  @GET("${ApiEndPoints.getCouponByCode}/{code}")
  Future<GiftCouponResponse> getCouponByCode(@Path() String code);

  /* -------------------------------------------------------------------------- */
  /* Reports                                  */
  /* -------------------------------------------------------------------------- */
  @GET(ApiEndPoints.ordersStatusReport)
  Future<ReportResponse> getOrdersReport(@Queries() PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.topReservations)
  Future<List<TopReservationResponse>> getTopReservations(
      @Queries() PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.employeesCount)
  Future<dynamic> getEmployeesCount(@Queries() PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.branchsCount)
  Future<dynamic> getBranchsCount(@Queries() PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.customersCount)
  Future<dynamic> getCustomersCount(@Queries() PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.servicesCount)
  Future<dynamic> getServicesCount(@Queries() PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.homeAnalysis)
  Future<HomeAnalysisResponse> getHomeAnalysis();
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.adminReport)
  Future<PaginationResponse> getAdminReport(
    @Queries() PaginationRequest request,
  );
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.analysisService)
  Future<SystemServicesReportResponse> getServicesAnalysis({
    @Query("limit") int limit = 200,
  });
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.branchsReport)
  Future<List<BranchReportResponse>> branchsReport(
      @Queries() PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.ordersFinancials)
  Future<FinancialOrdersResponse> ordersFinancials(
      @Queries() PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.offerReport)
  Future<List<OfferReportResponse>> offerReport();
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.sharableOfferReport)
  Future<List<SharableOfferReportResponse>> sharableOfferReport();
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.myReviews)
  Future<PaginationResponse> getMyReviews(@Queries() PaginationRequest request);

  /* -------------------------------------------------------------------------- */
  /* Receipt                                  */
  /* -------------------------------------------------------------------------- */
  @POST(ApiEndPoints.reservationReceipt)
  Future<CreatedReceiptResponse> createReservationReceipt(
    @Field() String reservationId,
    @Field() String message,
  );
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.receipts)
  Future<PaginationResponse> getReceipts(@Queries() PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.getAdminReportExcel)
  Future<ExcelResponse> getAdminReportExcel(
      @Queries() PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.getAdminReportExcelHistory)
  Future<PaginationResponse> getAdminReportExcelHistory(
      @Queries() PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.getServicesReportExcel)
  Future<ExcelResponse> getServicesReportExcel(
      @Queries() PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  @GET(ApiEndPoints.getPaymentGetawayReportExcel)
  Future<ExcelResponse> getPaymentGetawayReportExcel(
      @Queries() PaginationRequest reuest);

  /* ------------------------------------ - ----------------------------------- */
  @GET("${ApiEndPoints.reservationReceipt}/{id}")
  Future<OrderReceiptResponse> getReservationReceipt(
    @Path() String id,
  );
  /* ------------------------------------ - ----------------------------------- */
  @GET("receipt/refunded/{id}")
  Future<List<OrderReceiptResponse>> getReservationRefundReceipt(
      @Path() String id);
  /* ------------------------------------ - ----------------------------------- */
  @GET("action/{id}")
  Future<PaginationResponse> getOrderActionHstory(
    @Path() String id,
  );
}

class ApiEndPoints {
  /* ---------------------------------- Login --------------------------------- */
  static const String login = "auth/signin";
  static const String getProfile = "employee/show/profile";
  /* ----------------------------- Forget Password ---------------------------- */
  static const String forgetPassword = "auth/request/password/reset";
  static const String verifyOtp = "auth/verify/reset/token";
  static const String resetPassword = "auth/reset/password";
  static const String offerReport = "analysis/offer";
  static const String sharableOfferReport = "analysis/sharable/offer";
  /* ---------------------------------- Register --------------------------------- */
  static const String signup = "auth/signup";
  /* -------------------------------- Branches -------------------------------- */
  static const String branch = "branch";
  static const String branches = "branch/sorted";
  static const String branchTimeFrame = "working/branch";
  static const String branchCalender = "reservation/times";
  static const String branchAvailableTime = "slots/available";
  static const String branchNearestTimeSlot = "slots/nearest";
  /* -------------------------------- Services -------------------------------- */
  static const String getServices = "service/sort";
  static const String services = "service";
  /* --------------------------------- Rootosh -------------------------------- */
  static const String rootosh = "rootosh";
  static const String serviceRootosh = "rootosh/service";
  /* -------------------------------- Employees Types ------------------------------- */
  static const String employeesTypes = "employeetype";
  /* -------------------------------- Posotions ------------------------------- */
  static const String positions = "postion";
  /* ----------------------------- Payment Methods ---------------------------- */
  static const String paymentMethods = "payment";
  /* -------------------------------- Employees ------------------------------- */
  static const String employees = "employee";
  static const String topArtists = "employee/top/artists";
  /* --------------------------------- Offers --------------------------------- */
  static const String offers = "offer";
  static const String getActiveOffers = "offer/active";
  static const String updateOfferActive = "offer/update/active";
  static const String sharableOffers = "sharable/offer";
  static const String getActiveSharableOffers = "sharable/offer/active";
  static const String updateSharableOfferActive =
      "sharable/offer/update/active";
  /* ------------------------------- Reservation ------------------------------ */
  static const String reservations = "reservation";
  static const String changeReservationBranch = "reservation/update-branch";
  static const String changeReservationTime = "reservation/time";
  static const String changeRootoshReservationTime = "reservation/rootosh/time";
  static const String refundOrder = "order/refund";
  static const String orders = "order/sorted";
  static const String ordersByEmployee = "order/created/{id}";
  static const String getServicesReport = "service/with-reservation-count";
  static const String getPaymentGetawayReport = "transaction/statistics";
  static const String getAdminReportExcel = 'transaction/employee-file';
  static const String getAdminReportExcelHistory = 'report-history';
  static const String getPaymentGetawayReportExcel =
      'transaction/statistics-file';
  static const String getServicesReportExcel =
      'service/with-reservation-count-file';

  static const String refundedOrders = "order/refunded";
  static const String artistOrders = "order/filterd";
  static const String assignOrder = "order/assign";
  static const String addComment = "artist/comment";
  static const String orderComment = "comment";
  static const String changeOrderStatus = "order/status";
  static const String changeOrderPaymentStatus = "order/payment/status";
  static const String addReview = "review";
  static const String firstTimeOrder = "review/IsFirstOrder";
  static const String orderReview = "review/order";
  static const String reservationReceipt = "receipt/reservation";
  static const String receipts = "receipt";
  /* -------------------------------------------------------------------------- */
  /* Customers                                  */
  /* -------------------------------------------------------------------------- */
  static const String createCustomer = "reservation/customer";
  static const String getAllCustomers = "customer/sorted";
  static const String getCustomer = "customer";
  /* -------------------------------------------------------------------------- */
  /* Coupons                                   */
  /* -------------------------------------------------------------------------- */
  static const String giftCoupon = "gift/coupon";
  static const String getCouponByCode = "gift/coupon/couponCode";
  static const String updateCouponServices = "gift/coupon/update/services";

  /* -------------------------------------------------------------------------- */
  /* Reports                                   */
  /* -------------------------------------------------------------------------- */
  static const String ordersStatusReport = "order/status/count";
  static const String topReservations = "reservation/top5";
  static const String employeesCount = "employee/count";
  static const String branchsCount = "branch/count";
  static const String customersCount = "customer/count";
  static const String servicesCount = "service/count";
  static const String homeAnalysis = "analysis/count";
  static const String adminReport = "transaction/employee";
  static const String analysisService = "analysis/service";
  static const String branchsReport = "analysis/total/deposit";
  static const String ordersFinancials = "analysis/order";
  static const String myReviews = "review/mine";
  /* -------------------------------------------------------------------------- */
  /* Comments                                   */
  /* -------------------------------------------------------------------------- */
  static const String customerComments = "comment/customer";
  static const String artistComments = "comment/artist";
}