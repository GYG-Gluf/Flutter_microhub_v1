import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:easybook/app/extensions.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

import '../network/api/app_api.dart';
import '../network/request/backend/requests.dart';
import '../response/backend_responses/backend_responses.dart';

/* -------------------------------------------------------------------------- */
/* Class Abstraction                                                          */
/* -------------------------------------------------------------------------- */
abstract class RemoteDataSource {
  /* ---------------------------------- Login --------------------------------- */
  Future<AuthenticationResponse> login(LoginRequest request);
  /* ------------------------------- Create User ------------------------------ */
  Future<dynamic> signup(RegisterRequest request);
  /* ----------------------------- Forget Password ---------------------------- */
  Future<ForgetPasswordResponse> forgetPassword(String email);
  Future<dynamic> verifyOtp(String token, String otp);
  Future<dynamic> resetPassword(String token, String otp);
  /* -------------------------------------------------------------------------- */
  /* Branchs                                                                    */
  /* -------------------------------------------------------------------------- */
  Future<BranchResponse> createBranch(BranchRequest reuest, dynamic image);
  /* ------------------------------------ - ----------------------------------- */
  Future<BranchResponse> editBranch(
      String id, BranchRequest reuest, dynamic image);
  /* ------------------------------------ - ----------------------------------- */
  Future<List<BranchWorkingDayResponse>> createBranchTimeFrame(
      String branchId, List<BranchTimeFrameRequest> request);
  /* ------------------------------------ - ----------------------------------- */
  Future<void> editBranchTimeFrame(
      String branchId, BranchTimeFrameRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<PaginationResponse> getBranches(PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  Future<PaginationResponse> getBranchCalender(PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<List<BranchWorkingDayResponse>> getBranchTimeFrame(String id , String timezone);
  /* ------------------------------------ - ----------------------------------- */
  Future<void> deleteBranch(String branchId);
  Future<void> updateBranchActive(String branchId, bool isActive);
  Future<List<BranchResponse>> getDeletedBranches();
  Future<BranchResponse> restoreBranch(String branchId);
  Future<void> hardDeleteBranch(String branchId);
  /* ------------------------------------ - ----------------------------------- */
  Future<TimeSlotResponse> branchNearestTimeSlot(
    String branchId,
    List<String> services,
    List<String> rootosh,
  );
  /* ------------------------------------ - ----------------------------------- */
  Future<List<TimeSlotResponse>> branchAvailableTime(
      String branchId, int duration, DateTime date , String timeZone);
  /* -------------------------------- Services -------------------------------- */
  Future<PaginationResponse> getServices(PaginationRequest reuest);
  Future<ServiceResponse> createService(ServiceRequest reuest, dynamic image);
  Future<ServiceResponse> updateService(
      String id, ServiceRequest reuest, dynamic image);
  Future<void> deleteService(String id);
  Future<void> updateServiceActive(String id, bool isActive);
  Future<List<ServiceResponse>> getDeletedServices();
  Future<ServiceResponse> restoreService(String id);
  Future<void> hardDeleteService(String id);

  /* -------------------------------------------------------------------------- */
  /* Payment Methods                                                            */
  /* -------------------------------------------------------------------------- */
  Future<List<PaymentMethodResponse>> getPaymentMethods();
  Future<PaymentMethodResponse> createPaymentMethod(
    PaymentMethodRequest reuest,
    dynamic image,
  );
  Future<PaymentMethodResponse> editPaymentMethod(
    String id,
    PaymentMethodRequest reuest,
    dynamic image,
  );
  Future<dynamic> deletePaymentMethod(String id);
  /* -------------------------------------------------------------------------- */
  /* Employees Types                                                            */
  /* -------------------------------------------------------------------------- */
  Future<List<EmployeeTypeResponse>> getEmployeesTypes(
      PaginationRequest reuest);
  Future<EmployeeTypeResponse> createEmployeeType(EmployeeTypeRequest reuest);
  Future<EmployeeTypeResponse> editEmployeeType(
      String id, EmployeeTypeRequest reuest);
  Future<dynamic> deleteEmployeeType(String id);
  /* -------------------------------------------------------------------------- */
  /* Employees Positions                                                        */
  /* -------------------------------------------------------------------------- */
  Future<List<EmployeePositionResponse>> getEmployeesPositions(
      PaginationRequest reuest);
  Future<EmployeePositionResponse> createEmployeePosition(
      EmployeePositionRequest reuest);
  Future<EmployeePositionResponse> editEmployeePosition(
      String id, EmployeePositionRequest reuest);
  Future<dynamic> deleteEmployeePosition(String id);
  /* -------------------------------------------------------------------------- */
  /* Employees                                                                  */
  /* -------------------------------------------------------------------------- */
  Future<PaginationResponse> getEmployees(PaginationRequest reuest);
  Future<List<EmployeeResponse>> getTopArtists(PaginationRequest reuest);
  Future<EmployeeResponse> createEmployee(EmployeeRequest reuest, dynamic image);
  Future<EmployeeResponse> getProfile();
  Future<void> deleteEmployee(String id);
  Future<void> updateEmployeeActive(String id, bool isActive);
  Future<List<EmployeeResponse>> getDeletedEmployees();
  Future<EmployeeResponse> restoreEmployee(String id);
  Future<void> hardDeleteEmployee(String id);
  Future<EmployeeResponse> updateEmployee(
      String id, EmployeeRequest reuest, dynamic image);
  /* -------------------------------------------------------------------------- */
  /* Offers                                                                     */
  /* -------------------------------------------------------------------------- */
  Future<PaginationResponse> getOffers(PaginationRequest reuest);
  Future<List<OfferResponse>> getActiveOffers(String branch);
  Future<OfferResponse> createOffer(OfferRequest reuest);
  Future<OfferResponse> updateOffer(String id, OfferRequest reuest);
  Future<void> deleteOffer(String id);
  Future<OfferResponse> updateOfferActive(String id, bool active);
  /* -------------------------------------------------------------------------- */
  /* Sharable Offers                                                            */
  /* -------------------------------------------------------------------------- */

  Future<List<OfferResponse>> getSharableOffers(PaginationRequest reuest);
  Future<List<OfferResponse>> getActiveSharableOffers(String branch);
  Future<OfferResponse> createSharableOffer(OfferRequest reuest);
  Future<OfferResponse> updateSharableOffer(String id, OfferRequest reuest);
  Future<void> deleteSharableOffer(String id);
  Future<OfferResponse> updateSharableOfferActive(String id, bool active);

  /* -------------------------------------------------------------------------- */
  /* Rootosh                                                                    */
  /* -------------------------------------------------------------------------- */
  Future<PaginationResponse> getRootosh(PaginationRequest reuest);
  Future<List<RootoshResponse>> getServiceRootosh(String serviceId);
  Future<RootoshResponse> createRootosh(RootoshRequest reuest);
  Future<RootoshResponse> updateRootosh(String id, RootoshRequest reuest);
  Future<void> deleteRootosh(String id);
  /* -------------------------------------------------------------------------- */
  /* Customers                                                                  */
  /* -------------------------------------------------------------------------- */
  Future<PaginationResponse> getAllCustomers(PaginationRequest reuest);
  Future<SearchFilterResponse> searchFilter(PaginationRequest reuest);
  Future<PaginationResponse> customerComments(
      String id, PaginationRequest reuest);
  Future<PaginationResponse> artistComments(
      String id, PaginationRequest reuest);
  Future<CustomerResponse> createCustomer(CutomerRequest request);
  Future<CustomerResponse> getCustomer(String phone);
  /* -------------------------------------------------------------------------- */
  /* Reservations                                                               */
  /* -------------------------------------------------------------------------- */
  Future<CreatedReservationResponse> createReservation(
      ReservationRequest request, dynamic image);
  Future<PaginationResponse> getReservations(PaginationRequest request);
  Future<PaginationResponse> getOrders(PaginationRequest request);
  Future<PaginationResponse> getServicesReport(PaginationRequest request);
  Future<PaginationResponse> getOrdersByEmployee(
      DateRangeRequest request, String empId);
  Future<PaginationResponse> getPaymentGetawayReport(PaginationRequest request);
  Future<PaginationResponse> getRefundedOrders(DateRangeRequest request);
  Future<OrderResponse> getOrder(String id);
  Future<PaginationResponse> getArtistOrders(PaginationRequest request);
  Future<void> changeReservationTime(String reservationId, String dateTime);
  Future<void> changeReservationBranch(
    String reservationId,
    String branch,
    String startTime,
    String day,
  );
  Future<void> changeRootoshReservationTime(
      String reservationId, String dateTime);
  Future<void> assignOrder(String orderId, String artistId);
  Future<void> changeOrderStatus(String orderId, String status, dynamic image);
  Future<OrderResponse> refundOrderStatus(
    String orderId,
    String amount,
    String reason,
    String? paymentMethodId,
    dynamic image,
  );
  Future<void> cancelCoupon(String orderId);
  Future<void> changeOrderPaymentStatus(
    String orderId,
    String status,
    String paymentId,
    dynamic image,
  );
  Future<void> addReview(ReviewRequest request);
  Future<OrderCommentResponse?> getOrderComment(String id);
  Future<OrderCommentResponse> addComment(
    String orderId,
    String content,
    dynamic images,
  );
  Future<dynamic> firstTimeOrder(String id);
  Future<List<ReviewResponse>> orderReview(String id);
  Future<PaginationResponse> orderActionHistory(String id);
  /* -------------------------------------------------------------------------- */
  /* Reports                                                                    */
  /* -------------------------------------------------------------------------- */
  Future<ReportResponse> getOrdersReport(PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<List<TopReservationResponse>> getTopReservations(
      PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<dynamic> getEmployeesCount(PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<dynamic> getBranchsCount(PaginationRequest request);

  /* ------------------------------------ - ----------------------------------- */
  Future<dynamic> getCustomersCount(PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<dynamic> getServicesCount(PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<List<EmployeeOrdersResponse>> getEmployeeOrdersreport(
      PaginationRequest reuest);
  Future<List<EmployeeOrdersResponse>> getCurrentEmployeeOrdersreport(
      PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  Future<ExcelResponse> getAdminReportExcel(PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  Future<PaginationResponse> getAdminReportExcelHistory(
      PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */

  Future<ExcelResponse> getServicesReportExcel(PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */

  Future<ExcelResponse> getPaymentGetawayReportExcel(PaginationRequest reuest);
  /* ------------------------------------ - ----------------------------------- */
  Future<SystemServicesReportResponse> getServicesAnalysis();
  /* ------------------------------------ - ----------------------------------- */
  Future<HomeAnalysisResponse> getHomeAnalysis();
  /* ------------------------------------ - ----------------------------------- */
  Future<PaginationResponse> getAdminReport(PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<List<BranchReportResponse>> branchsReport(PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<List<OfferReportResponse>> offerReport();
  /* ------------------------------------ - ----------------------------------- */
  Future<List<SharableOfferReportResponse>> sharableOfferReport();
  /* ------------------------------------ - ----------------------------------- */
  Future<FinancialOrdersResponse> ordersFinancials(PaginationRequest request);

  /* -------------------------------------------------------------------------- */
  /* Receipt                                                                    */
  /* -------------------------------------------------------------------------- */
  Future<CreatedReceiptResponse> createReservationReceipt(
      String reservatiodId, String message);
  Future<PaginationResponse> getReceipts(PaginationRequest reuest);
  Future<OrderReceiptResponse> getReservationReceipt(String reservatiodId);
  Future<List<OrderReceiptResponse>> getReservationRefundReceipt(
      String reservatiodId);
  /* -------------------------------------------------------------------------- */
  /* Gift Coupons                                                               */
  /* -------------------------------------------------------------------------- */
  Future<GiftCouponResponse> createGiftCoupon(
    String orderId,
    String customerId,
  );
  /* ------------------------------------ - ----------------------------------- */
  Future<GiftCouponResponse> updateCouponServices(
    String id,
    List<String> services,
  );
  /* ------------------------------------ - ----------------------------------- */
  Future<GiftCouponResponse> getGiftCoupon(String id);
  /* ------------------------------------ - ----------------------------------- */
  Future<GiftCouponResponse> getCouponByCode(String code);
  /* ------------------------------------ - ----------------------------------- */
  Future<PaginationResponse> getMyReviews(PaginationRequest reuest);
}

/* -------------------------------------------------------------------------- */
/* Remote Data Source Implementation                                          */
/* -------------------------------------------------------------------------- */
class RemoteDataSourceImpl implements RemoteDataSource {
  RemoteDataSourceImpl(AppServiceClient serviceClient)
      : _serviceClient = serviceClient;
  final AppServiceClient _serviceClient;

  Future<MultipartFile?> _getMultipart(dynamic image) async {
    if (image == null) return null;
    
    Uint8List bytes;
    if (image is Uint8List) {
      bytes = image;
    } else if (image is File) {
      bytes = await image.readAsBytes();
    } else {
      return null;
    }

    var compressedBytes = await FlutterImageCompress.compressWithList(
      bytes,
      minWidth: 800,
      minHeight: 800,
      quality: 60,
    );

    return MultipartFile.fromBytes(
      compressedBytes,
      filename: 'upload_${DateTime.now().millisecondsSinceEpoch}.jpg',
    );
  }

/* -------------------------------------------------------------------------- */
/* Login                                                                      */
/* -------------------------------------------------------------------------- */
  @override
  Future<AuthenticationResponse> login(LoginRequest request) async =>
      await _serviceClient.login(request);
  /* -------------------------------------------------------------------------- */
  /* Forget Password                                                            */
  /* -------------------------------------------------------------------------- */
  @override
  Future<ForgetPasswordResponse> forgetPassword(String email) async =>
      await _serviceClient.forgetPassword(email);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<dynamic> verifyOtp(String token, String otp) async =>
      await _serviceClient.verifyOtp(token, otp);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<dynamic> resetPassword(String token, String newPassword) async =>
      await _serviceClient.resetPassword(token, newPassword);
  /* -------------------------------------------------------------------------- */
  /* Signup                                                                     */
  /* -------------------------------------------------------------------------- */
  @override
  Future<dynamic> signup(RegisterRequest request) async =>
      await _serviceClient.signup(request);

  /* -------------------------------------------------------------------------- */
  /* Branches                                                                   */
  /* -------------------------------------------------------------------------- */
  @override
  Future<BranchResponse> createBranch(BranchRequest reuest, dynamic image) async =>
      _serviceClient.createBranch(reuest.name, reuest.location, (await _getMultipart(image))!);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<BranchResponse> editBranch(
          String id, BranchRequest reuest, dynamic image) async =>
      _serviceClient.editBranch(id, reuest.name, reuest.location, await _getMultipart(image));
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<PaginationResponse> getBranches(PaginationRequest reuest) async =>
      _serviceClient.getBranches(reuest);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<PaginationResponse> getBranchCalender(
          PaginationRequest reuest) async =>
      _serviceClient.getBranchCalender(reuest);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<List<BranchWorkingDayResponse>> getBranchTimeFrame(String branchId, String timezone) =>
      _serviceClient.getBranchTimeFrame(branchId , timezone);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<List<BranchWorkingDayResponse>> createBranchTimeFrame(
          String branchId, List<BranchTimeFrameRequest> request) =>
      _serviceClient.createBranchTimeFrame(branchId, request);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<void> editBranchTimeFrame(
          String branchId, BranchTimeFrameRequest request) =>
      _serviceClient.editBranchTimeFrame(branchId, request);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<void> deleteBranch(String branchId) =>
      _serviceClient.deleteBranch(branchId);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<void> updateBranchActive(String branchId, bool isActive) =>
      _serviceClient.updateBranchActive(branchId, isActive);

  @override
  Future<List<BranchResponse>> getDeletedBranches() =>
      _serviceClient.getDeletedBranches();

  @override
  Future<BranchResponse> restoreBranch(String branchId) =>
      _serviceClient.restoreBranch(branchId);

  @override
  Future<void> hardDeleteBranch(String branchId) =>
      _serviceClient.hardDeleteBranch(branchId);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<TimeSlotResponse> branchNearestTimeSlot(
    String branchId,
    List<String> services,
    List<String> rootosh,
  ) =>
      _serviceClient.branchNearestTimeSlot(
        services.isEmpty ? null : services.reduce((a, b) => "$a,$b"),
        rootosh.isEmpty ? null : rootosh.reduce((a, b) => "$a,$b"),
        branchId,
      );
  /* ------------------------------------ - ----------------------------------- */

  @override
  Future<List<TimeSlotResponse>> branchAvailableTime(
          String branchId, int duration, DateTime date , String timeZone) =>
      _serviceClient.branchAvailableTime(
        branchId,
        date.year,
        date.month,
        date.day,
        duration,
        timeZone,
      );
  /* ------------------------------------ - ----------------------------------- */

/* -------------------------------------------------------------------------- */
/* Services                                                                   */
/* -------------------------------------------------------------------------- */

  @override
  Future<PaginationResponse> getServices(PaginationRequest reuest) async =>
      _serviceClient.getServices(reuest);

  @override
  Future<ServiceResponse> createService(
          ServiceRequest reuest, dynamic image) async =>
      _serviceClient.createService(
        reuest.arabicName,
        reuest.englishName,
        reuest.durationMins,
        reuest.rootoshNumber,
        reuest.monthsToExpire,
        reuest.price,
        (await _getMultipart(image))!,
      );

  @override
  Future<ServiceResponse> updateService(
          String id, ServiceRequest reuest, dynamic image) async =>
      _serviceClient.updateService(
        id,
        reuest.arabicName,
        reuest.englishName,
        reuest.durationMins,
        reuest.rootoshNumber,
        reuest.monthsToExpire,
        reuest.price,
        await _getMultipart(image),
      );

  @override
  Future<void> deleteService(String id) => _serviceClient.deleteService(id);

  @override
  Future<void> updateServiceActive(String id, bool isActive) =>
      _serviceClient.updateServiceActive(id, isActive);

  @override
  Future<List<ServiceResponse>> getDeletedServices() =>
      _serviceClient.getDeletedServices();

  @override
  Future<ServiceResponse> restoreService(String id) =>
      _serviceClient.restoreService(id);

  @override
  Future<void> hardDeleteService(String id) =>
      _serviceClient.hardDeleteService(id);

  /* -------------------------------------------------------------------------- */
  /* Payment Methods                                                            */
  /* -------------------------------------------------------------------------- */
  @override
  Future<List<PaymentMethodResponse>> getPaymentMethods() async =>
      _serviceClient.paymentMethods();

  @override
  Future<PaymentMethodResponse> createPaymentMethod(
    PaymentMethodRequest reuest,
    dynamic image,
  ) async =>
      _serviceClient.createPaymentMethod(
        reuest.methodArabic,
        reuest.methodEnglish,
        (await _getMultipart(image))!,
      );
  @override
  Future<PaymentMethodResponse> editPaymentMethod(
    String id,
    PaymentMethodRequest reuest,
    dynamic image,
  ) async =>
      _serviceClient.updatePaymentMethod(
        id,
        reuest.methodArabic,
        reuest.methodEnglish,
        await _getMultipart(image),
      );
  @override
  Future<dynamic> deletePaymentMethod(String id) async =>
      _serviceClient.deletePaymentMethod(id);

  /* -------------------------------------------------------------------------- */
  /* Employees Types                                                            */
  /* -------------------------------------------------------------------------- */
  @override
  Future<List<EmployeeTypeResponse>> getEmployeesTypes(
          PaginationRequest reuest) async =>
      _serviceClient.getEmployeesTypes(reuest);

  @override
  Future<EmployeeTypeResponse> createEmployeeType(
          EmployeeTypeRequest reuest) async =>
      _serviceClient.createEmployeeType(reuest);
  @override
  Future<EmployeeTypeResponse> editEmployeeType(
          String id, EmployeeTypeRequest reuest) async =>
      _serviceClient.updateEmployeeType(id, reuest);
  @override
  Future<dynamic> deleteEmployeeType(String id) async =>
      _serviceClient.deleteEmployeeType(id);

  /* -------------------------------------------------------------------------- */
  /* Employee Positions                                                         */
  /* -------------------------------------------------------------------------- */
  @override
  Future<List<EmployeePositionResponse>> getEmployeesPositions(
          PaginationRequest reuest) async =>
      _serviceClient.getEmployeesPositions(reuest);

  @override
  Future<EmployeePositionResponse> createEmployeePosition(
          EmployeePositionRequest reuest) async =>
      _serviceClient.createEmployeePosition(reuest);
  @override
  Future<EmployeePositionResponse> editEmployeePosition(
          String id, EmployeePositionRequest reuest) async =>
      _serviceClient.updateEmployeePosition(id, reuest);
  @override
  Future<dynamic> deleteEmployeePosition(String id) async =>
      _serviceClient.deleteEmployeePosition(id);
  /* -------------------------------------------------------------------------- */
  /* Employees                                                                  */
  /* -------------------------------------------------------------------------- */
  @override
  Future<PaginationResponse> getEmployees(PaginationRequest reuest) async =>
      _serviceClient.getEmployees(reuest);

  @override
  /* ------------------------------------ - ----------------------------------- */
  Future<EmployeeResponse> getProfile() => _serviceClient.getProfile();

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<List<EmployeeResponse>> getTopArtists(PaginationRequest reuest) =>
      _serviceClient.getTopArtists(reuest);

  @override
  Future<EmployeeResponse> createEmployee(
          EmployeeRequest reuest, dynamic image) async =>
      _serviceClient.createEmployee(
        reuest.arabicName,
        reuest.englishName,
        reuest.branchId,
        reuest.position,
        reuest.employeeType,
        reuest.email,
        reuest.countryCode,
        reuest.phoneNumber,
        reuest.password.orEmpty(),
        reuest.available,
        reuest.workingHours,
        (await _getMultipart(image))!,
      );

  @override
  Future<EmployeeResponse> updateEmployee(
    String id,
    EmployeeRequest reuest,
    dynamic image,
  ) async =>
      _serviceClient.updateEmployee(
        id,
        reuest.arabicName,
        reuest.englishName,
        reuest.branchId,
        reuest.position,
        reuest.employeeType,
        reuest.email,
        reuest.countryCode,
        reuest.phoneNumber,
        reuest.password,
        reuest.available,
        reuest.workingHours,
        await _getMultipart(image),
      );

  @override
  Future<void> deleteEmployee(String id) => _serviceClient.deleteEmployee(id);

  @override
  Future<void> updateEmployeeActive(String id, bool isActive) =>
      _serviceClient.updateEmployeeActive(id, isActive);

  @override
  Future<List<EmployeeResponse>> getDeletedEmployees() =>
      _serviceClient.getDeletedEmployees();

  @override
  Future<EmployeeResponse> restoreEmployee(String id) =>
      _serviceClient.restoreEmployee(id);

  @override
  Future<void> hardDeleteEmployee(String id) =>
      _serviceClient.hardDeleteEmployee(id);

  /* -------------------------------------------------------------------------- */
  /* Offers                                                                     */
  /* -------------------------------------------------------------------------- */
  @override
  Future<PaginationResponse> getOffers(PaginationRequest reuest) async =>
      _serviceClient.getOffers(reuest);
  @override
  Future<List<OfferResponse>> getActiveOffers(String branch) async =>
      _serviceClient.activeOffers(branch);
  @override
  Future<OfferResponse> createOffer(OfferRequest reuest) async =>
      _serviceClient.createOffer(reuest);
  @override
  Future<OfferResponse> updateOffer(String id, OfferRequest reuest) async =>
      _serviceClient.updateOffer(id, reuest);
  @override
  Future<void> deleteOffer(String id) async => _serviceClient.deleteOffer(id);
  @override
  Future<OfferResponse> updateOfferActive(String id, bool active) async =>
      _serviceClient.updateOfferActive(id, active);
  /* -------------------------------------------------------------------------- */
  /* Sharable Offers                                                            */
  /* -------------------------------------------------------------------------- */
  @override
  Future<List<OfferResponse>> getSharableOffers(
          PaginationRequest reuest) async =>
      _serviceClient.getSharableOffers(reuest);
  @override
  Future<List<OfferResponse>> getActiveSharableOffers(String branch) async =>
      _serviceClient.getActiveSharableOffers(branch);
  @override
  Future<OfferResponse> createSharableOffer(OfferRequest reuest) async =>
      _serviceClient.createSharableOffer(reuest);
  @override
  Future<OfferResponse> updateSharableOffer(
          String id, OfferRequest reuest) async =>
      _serviceClient.updateSharableOffer(id, reuest);
  @override
  Future<void> deleteSharableOffer(String id) async =>
      _serviceClient.deleteSharableOffer(id);
  @override
  Future<OfferResponse> updateSharableOfferActive(
          String id, bool active) async =>
      _serviceClient.updateSharableOfferActive(id, active);

  /* -------------------------------------------------------------------------- */
  /* Rootosh                                                                    */
  /* -------------------------------------------------------------------------- */
  @override
  Future<PaginationResponse> getRootosh(PaginationRequest reuest) =>
      _serviceClient.getRootosh(reuest);
  @override
  Future<List<RootoshResponse>> getServiceRootosh(String serviceId) =>
      _serviceClient.getServiceRootosh(serviceId);
  @override
  Future<RootoshResponse> createRootosh(RootoshRequest reuest) =>
      _serviceClient.createRootosh(reuest);
  @override
  Future<RootoshResponse> updateRootosh(String id, RootoshRequest reuest) =>
      _serviceClient.updateRootosh(id, reuest);
  @override
  Future<void> deleteRootosh(String id) => _serviceClient.deleteRootosh(id);

  /* -------------------------------------------------------------------------- */
  /* Reservations                                                               */
  /* -------------------------------------------------------------------------- */
  @override
  Future<PaginationResponse> getReservations(PaginationRequest request) async =>
      _serviceClient.getReservations(request);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<PaginationResponse> getOrders(PaginationRequest request) async =>
      _serviceClient.getOrders(request);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<PaginationResponse> getOrdersByEmployee(
          DateRangeRequest request, String empId) async =>
      _serviceClient.getOrdersByEmployee(
        empId,
        request,
      );
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<PaginationResponse> getServicesReport(
    PaginationRequest request,
  ) async =>
      _serviceClient.getServicesReport(
        request,
      );

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<PaginationResponse> getPaymentGetawayReport(
          PaginationRequest request) async =>
      _serviceClient.getPaymentGetawayReport(request);

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<PaginationResponse> getRefundedOrders(
          DateRangeRequest request) async =>
      _serviceClient.getRefundedOrders(request);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<OrderResponse> getOrder(String id) async =>
      _serviceClient.getOrder(id);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<PaginationResponse> getArtistOrders(PaginationRequest request) async =>
      _serviceClient.getArtistOrders(request);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<void> changeOrderStatus(
    String orderId,
    String status,
    dynamic image,
  ) async =>
      _serviceClient.changeOrderStatus(
        orderId,
        status,
        await _getMultipart(image),
      );
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<OrderResponse> refundOrderStatus(
    String orderId,
    String amount,
    String reason,
    String? paymentMethodId,
    dynamic image,
  ) async =>
      _serviceClient.refundOrderStatus(
        orderId,
        amount,
        reason,
        paymentMethodId,
        await _getMultipart(image),
      );
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<void> cancelCoupon(String couponCode) async =>
      _serviceClient.cancelCoupon(couponCode);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<void> changeOrderPaymentStatus(
    String orderId,
    String status,
    String paymentId,
    dynamic image,
  ) async =>
      _serviceClient.changeOrderPaymentStatus(
        orderId,
        status,
        paymentId,
        await _getMultipart(image),
      );
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<void> addReview(ReviewRequest request) async =>
      _serviceClient.addReview(request);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<void> assignOrder(String orderId, String artistId) async =>
      _serviceClient.assignOrder(orderId, artistId);

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<void> changeReservationTime(
          String reservationId, String dateTime) async =>
      _serviceClient.changeReservationTime(reservationId, dateTime);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<void> changeReservationBranch(
    String reservationId,
    String branch,
    String startTime,
    String day,
  ) async =>
      _serviceClient.changeReservationBranch(
          reservationId, branch, startTime, day);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<void> changeRootoshReservationTime(
          String reservationId, String dateTime) async =>
      _serviceClient.changeRootoshReservationTime(reservationId, dateTime);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<OrderCommentResponse?> getOrderComment(String id) async =>
      _serviceClient.getOrderComment(id);
  /* ------------------------------------ - ----------------------------------- */
  /* -------------------------------------------------------------------------- */
  /* Customers                                                                  */
  /* -------------------------------------------------------------------------- */
  @override
  Future<CustomerResponse> createCustomer(CutomerRequest request) async =>
      _serviceClient.createCustomer(request);
  @override
  Future<PaginationResponse> getAllCustomers(PaginationRequest reuest) async =>
      _serviceClient.getAllCustomers(reuest);
  @override
  Future<SearchFilterResponse> searchFilter(PaginationRequest reuest) async =>
      _serviceClient.searchFilter(reuest);
  @override
  Future<PaginationResponse> customerComments(
          String id, PaginationRequest reuest) async =>
      _serviceClient.customerComments(id, reuest);
  @override
  Future<PaginationResponse> artistComments(
          String id, PaginationRequest reuest) async =>
      _serviceClient.artistComments(id, reuest);
  @override
  Future<CustomerResponse> getCustomer(String phone) async =>
      _serviceClient.getCustomer(phone);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<OrderCommentResponse> addComment(
    String orderId,
    String content,
    dynamic images,
  ) async {
    List<MultipartFile> multipartImages = [];
    if (images is List) {
      for (var img in images) {
        final mp = await _getMultipart(img);
        if (mp != null) multipartImages.add(mp);
      }
    } else {
       final mp = await _getMultipart(images);
       if (mp != null) multipartImages.add(mp);
    }
    return _serviceClient.addComment(orderId, content, multipartImages);
  }
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<dynamic> firstTimeOrder(String id) =>
      _serviceClient.firstTimeOrder(id);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<List<ReviewResponse>> orderReview(String id) =>
      _serviceClient.orderReview(id);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<PaginationResponse> orderActionHistory(String id) =>
      _serviceClient.getOrderActionHstory(id);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<CreatedReservationResponse> createReservation(
    ReservationRequest request,
    dynamic image,
  ) async =>
      _serviceClient.createReservation(
        request.branchId,
        request.day,
        request.offerId,
        request.sharableOfferId,
        request.couponCode,
        request.paymentId,
        request.servicesIds.isEmpty
            ? null
            : request.servicesIds.reduce((a, b) => "$a,$b"),
        request.rootoshIds.isEmpty
            ? null
            : request.rootoshIds.reduce((a, b) => "$a,$b"),
        request.phoneNumber,
        request.deposit,
        request.customStartTime,
        await _getMultipart(image),
      );

  /* -------------------------------------------------------------------------- */
  /* Reports                                                                    */
  /* -------------------------------------------------------------------------- */
  @override
  Future<ReportResponse> getOrdersReport(PaginationRequest request) async =>
      _serviceClient.getOrdersReport(request);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<List<TopReservationResponse>> getTopReservations(
          PaginationRequest request) async =>
      _serviceClient.getTopReservations(request);
/* ------------------------------------ - ----------------------------------- */
  @override
  Future<dynamic> getEmployeesCount(PaginationRequest request) async =>
      _serviceClient.getEmployeesCount(request);
/* ------------------------------------ - ----------------------------------- */
  @override
  Future<dynamic> getBranchsCount(PaginationRequest request) async =>
      _serviceClient.getBranchsCount(request);
/* ------------------------------------ - ----------------------------------- */
  @override
  Future<dynamic> getCustomersCount(PaginationRequest request) async =>
      _serviceClient.getCustomersCount(request);
/* ------------------------------------ - ----------------------------------- */
  @override
  Future<dynamic> getServicesCount(PaginationRequest request) async =>
      _serviceClient.getServicesCount(request);
/* ------------------------------------ - ----------------------------------- */
  @override
  Future<List<EmployeeOrdersResponse>> getEmployeeOrdersreport(
          PaginationRequest reuest) async =>
      _serviceClient.getEmployeeOrdersreport(reuest);

  @override
  Future<List<EmployeeOrdersResponse>> getCurrentEmployeeOrdersreport(
          PaginationRequest reuest) async =>
      _serviceClient.getCurrentEmployeeOrdersreport(reuest);

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<SystemServicesReportResponse> getServicesAnalysis() async =>
      _serviceClient.getServicesAnalysis();
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<HomeAnalysisResponse> getHomeAnalysis() async =>
      _serviceClient.getHomeAnalysis();
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<PaginationResponse> getAdminReport(PaginationRequest request) async =>
      _serviceClient.getAdminReport(request);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<List<BranchReportResponse>> branchsReport(
          PaginationRequest request) async =>
      _serviceClient.branchsReport(request);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<FinancialOrdersResponse> ordersFinancials(
          PaginationRequest request) async =>
      _serviceClient.ordersFinancials(request);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<List<OfferReportResponse>> offerReport() async =>
      _serviceClient.offerReport();
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<List<SharableOfferReportResponse>> sharableOfferReport() async =>
      _serviceClient.sharableOfferReport();

  /* -------------------------------------------------------------------------- */
  /* Receipt                                                                    */
  /* -------------------------------------------------------------------------- */
  @override
  Future<CreatedReceiptResponse> createReservationReceipt(
          String reservatiodId, String message) =>
      _serviceClient.createReservationReceipt(reservatiodId, message);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<PaginationResponse> getReceipts(PaginationRequest reuest) =>
      _serviceClient.getReceipts(reuest);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<ExcelResponse> getAdminReportExcel(PaginationRequest reuest) =>
      _serviceClient.getAdminReportExcel(reuest);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<PaginationResponse> getAdminReportExcelHistory(
          PaginationRequest reuest) =>
      _serviceClient.getAdminReportExcelHistory(reuest);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<ExcelResponse> getServicesReportExcel(PaginationRequest reuest) =>
      _serviceClient.getServicesReportExcel(reuest);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<ExcelResponse> getPaymentGetawayReportExcel(
          PaginationRequest reuest) =>
      _serviceClient.getPaymentGetawayReportExcel(reuest);

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<OrderReceiptResponse> getReservationReceipt(String reservatiodId) =>
      _serviceClient.getReservationReceipt(reservatiodId);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<List<OrderReceiptResponse>> getReservationRefundReceipt(
          String reservatiodId) =>
      _serviceClient.getReservationRefundReceipt(reservatiodId);
  /* -------------------------------------------------------------------------- */
  /* Gift Coupons                                                               */
  /* -------------------------------------------------------------------------- */
  @override
  Future<GiftCouponResponse> createGiftCoupon(
    String orderId,
    String customerId,
  ) =>
      _serviceClient.createGiftCoupon(orderId, customerId);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<GiftCouponResponse> updateCouponServices(
    String id,
    List<String> services,
  ) =>
      _serviceClient.updateCouponServices(id, services);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<GiftCouponResponse> getGiftCoupon(String id) =>
      _serviceClient.getGiftCoupon(id);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<GiftCouponResponse> getCouponByCode(String code) =>
      _serviceClient.getCouponByCode(code);
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<PaginationResponse> getMyReviews(PaginationRequest reuest) =>
      _serviceClient.getMyReviews(reuest);
}