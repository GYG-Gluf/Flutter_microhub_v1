import 'package:dartz/dartz.dart';

import '../../data/network/handlers/failure.dart';
import '../../data/network/request/backend/requests.dart';
import '../models/backend_models.dart';

abstract class BackendRepository {
  /* -------------------------------------------------------------------------- */
  /* Authentication                               */
  /* -------------------------------------------------------------------------- */
  Future<Either<Failure, AuthenticationResult>> login(LoginRequest request);
  Future<Either<Failure, String>> signup(RegisterRequest request);
  Future<Either<Failure, String>> forgetPassword(String email);
  Future<Either<Failure, void>> verifyOtp(String token, String otp);
  Future<Either<Failure, void>> resetPassword(String token, String newPassword);

  /* ------------------------------------ - ----------------------------------- */
  /* -------------------------------- Branches -------------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, Branch>> createBranch(
      BranchRequest request, dynamic image);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, Branch>> editBranch(
      String id, BranchRequest request, dynamic image);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, PaginationResult<Branch>>> getBranches(
      PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, PaginationResult<ActiveTimeSlot>>> getBranchCalender(
      PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, List<BranchWorkingDay>>> getBranchTimeFrame(
      String branchId);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, List<BranchWorkingDay>>> createBranchTimeFrame(
      String branchId, List<BranchTimeFrameRequest> request);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, void>> editBranchTimeFrame(
      String branchId, BranchTimeFrameRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, List<Branch>>> getDeletedBranches();
  Future<Either<Failure, Branch>> restoreBranch(String branchId);
  Future<Either<Failure, void>> hardDeleteBranch(String branchId);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, TimeSlot>> branchNearestTimeSlot(
    String branchId,
    List<String> services,
    List<String> rootosh,
  );
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, List<TimeSlot>>> branchAvailableTime(
      String branchId, int duration, DateTime date);

  /* ------------------------------------ - ----------------------------------- */
  /* -------------------------------- Services -------------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, SystemService>> createService(
      ServiceRequest request, dynamic image);
  Future<Either<Failure, SystemService>> updateService(
      String id, ServiceRequest request, dynamic image);
  Future<Either<Failure, PaginationResult<SystemService>>>
      getAvaialableServices(PaginationRequest request);
  Future<Either<Failure, void>> deleteService(String id);
  Future<Either<Failure, void>> updateServiceActive(String id, bool isActive);
  Future<Either<Failure, List<SystemService>>> getDeletedServices();
  Future<Either<Failure, SystemService>> restoreService(String id);
  Future<Either<Failure, void>> hardDeleteService(String id);

  /* ------------------------------------ - ----------------------------------- */
  /* ----------------------------- Payment Methods ---------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, PaymentMethod>> createPaymentMethod(
      PaymentMethodRequest request, dynamic image);
  Future<Either<Failure, List<PaymentMethod>>> getPaymentMethods();
  Future<Either<Failure, PaymentMethod>> editPaymentMethod(
      String id, PaymentMethodRequest request, dynamic image);
  Future<Either<Failure, void>> deletePaymentMethod(String id);

  /* ------------------------------------ - ----------------------------------- */
  /* --------------------------- Employee Positions --------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, EmployeePosition>> createEmployeePosition(
      EmployeePositionRequest request);
  Future<Either<Failure, List<EmployeePosition>>> getEmployeePositions(
      PaginationRequest request);
  Future<Either<Failure, EmployeePosition>> editEmployeePosition(
      String id, EmployeePositionRequest request);
  Future<Either<Failure, void>> deleteEmployeePosition(String id);
  /* ------------------------------------ - ----------------------------------- */
  /* ----------------------------- Employee Types ----------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, EmployeeType>> createEmployeeType(
      EmployeeTypeRequest request);
  Future<Either<Failure, List<EmployeeType>>> getEmployeeTypes(
      PaginationRequest request);
  Future<Either<Failure, EmployeeType>> editEmployeeType(
      String id, EmployeeTypeRequest request);
  Future<Either<Failure, void>> deleteEmployeeType(String id);
  /* ------------------------------------ - ----------------------------------- */
  /* -------------------------------- Employees ------------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, Employee>> createEmployee(
      EmployeeRequest request, dynamic image);
  Future<Either<Failure, Employee>> getProfile();

  Future<Either<Failure, List<Employee>>> getTopArtists(
      PaginationRequest request);

  Future<Either<Failure, Employee>> updateEmployee(
      String id, EmployeeRequest request, dynamic image);
  Future<Either<Failure, PaginationResult<Employee>>> getEmployees(
      PaginationRequest request);
  Future<Either<Failure, void>> deleteEmployee(String id);
  Future<Either<Failure, void>> updateEmployeeActive(String id, bool isActive);
  Future<Either<Failure, List<Employee>>> getDeletedEmployees();
  Future<Either<Failure, Employee>> restoreEmployee(String id);
  Future<Either<Failure, void>> hardDeleteEmployee(String id);

  /* ------------------------------------ - ----------------------------------- */
  /* --------------------------------- Offers --------------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, PaginationResult<Offer>>> getOffers(
      PaginationRequest request);
  Future<Either<Failure, List<Offer>>> getActiveOffers(String branch);
  Future<Either<Failure, Offer>> createOffer(OfferRequest request);
  Future<Either<Failure, Offer>> updateOffer(String id, OfferRequest request);
  Future<Either<Failure, void>> deleteOffer(String id);
  Future<Either<Failure, void>> updateOfferActive(String id, bool active);
  /* ------------------------------------ - ----------------------------------- */
  /* ----------------------------- Sharable Offers ---------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, List<Offer>>> getSharableOffers(
      PaginationRequest request);
  Future<Either<Failure, List<Offer>>> getActiveSharableOffers(String branch);
  Future<Either<Failure, Offer>> createSharableOffer(OfferRequest request);
  Future<Either<Failure, Offer>> updateSharableOffer(
      String id, OfferRequest request);
  Future<Either<Failure, void>> deleteSharableOffer(String id);
  Future<Either<Failure, void>> updateSharableOfferActive(
      String id, bool active);

  /* ------------------------------------ - ----------------------------------- */
  /* --------------------------------- Rootosh -------------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, PaginationResult<Rootosh>>> getRootosh(
      PaginationRequest request);
  Future<Either<Failure, List<Rootosh>>> getServiceRootosh(String serviceId);
  Future<Either<Failure, Rootosh>> createRootosh(RootoshRequest request);
  Future<Either<Failure, Rootosh>> updateRootosh(
      String id, RootoshRequest request);
  Future<Either<Failure, void>> deleteRootosh(String id);

  Future<Either<Failure, SearchFilter>> searchFilter(PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  /* ------------------------------ Reservations ------------------------------ */
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, PaginationResult<Reservation>>> getReservations(
      PaginationRequest request);
  Future<Either<Failure, PaginationResult<ReservationOrder>>> getOrders(
      PaginationRequest request);
  Future<Either<Failure, UnPaginationResult<ReservationOrder>>>
      getRefundedOrders(DateRangeRequest request);

  Future<Either<Failure, UnPaginationResult<ReservationOrder>>>
      getOrdersByEmployee(DateRangeRequest request, String empId);
  Future<Either<Failure, PaginationResult<ServicesReport>>>
      getServicesReportEmployee(
    PaginationRequest request,
  );
  Future<Either<Failure, ExcelReport>> getAdminReportExcel(
      PaginationRequest request);
  Future<Either<Failure, PaginationResult<ExcelHistory>>>
      getAdminReportExcelHistory(PaginationRequest request);
  Future<Either<Failure, ExcelReport>> getServicesReportExcel(
      PaginationRequest request);
  Future<Either<Failure, ExcelReport>> getPaymentGetawayReportExcel(
      PaginationRequest request);
  Future<Either<Failure, UnPaginationResult<PaymentGetawayReport>>>
      getPaymentGetawayReport(PaginationRequest request);
  Future<Either<Failure, PaginationResult<ReservationOrder>>> getArtistOrders(
      PaginationRequest request);
  Future<Either<Failure, OrderComment>> getOrderComment(String id);
  Future<Either<Failure, PaginationResult<Customer>>> getAllCustomers(
      PaginationRequest request);
  Future<Either<Failure, PaginationResult<OrderComment>>> customerComments(
      String id, PaginationRequest request);
  Future<Either<Failure, PaginationResult<OrderComment>>> artistComments(
      String id, PaginationRequest request);
  Future<Either<Failure, Reservation>> createReservation(
    ReservationRequest request,
    dynamic image,
  );

  Future<Either<Failure, OrderComment>> addComment(
    String orderId,
    String content,
    List<dynamic> images,
  );
  Future<Either<Failure, bool>> firstTimeOrder(String id);
  Future<Either<Failure, List<Review>>> orderReview(String id);

  Future<Either<Failure, Customer>> createCustomer(CutomerRequest request);
  Future<Either<Failure, Customer>> getCustomer(String phone);
  Future<Either<Failure, void>> changeReservationTime(
      String reservationId, String dateTime);
  Future<Either<Failure, void>> changeReservationBranch(
    String reservationId,
    String branch,
    String startTime,
      String day,
  );
  Future<Either<Failure, void>> changeRootoshReservationTime(
      String reservationId, String dateTime);
  Future<Either<Failure, void>> assignOrder(String orderId, String artistId);
  Future<Either<Failure, void>> addReview(ReviewRequest request);
  Future<Either<Failure, void>> changeOrderStatus(
    String orderId,
    String status,
    dynamic image,
  );
  Future<Either<Failure, ReservationOrder>> refundOrder(
    String orderId,
    String amount,
    String reason,
    String? paymentMethodId,
    dynamic image,
  );
  Future<Either<Failure, void>> cancelCoupon(String couponCode);
  Future<Either<Failure, void>> changeOrderPaymentStatus(
    String orderId,
    String status,
    String paymentId,
    dynamic image,
  );
  Future<Either<Failure, PaginationResult<OrderAction>>> getOrderActionHistory(
      String id);
  /* -------------------------------------------------------------------------- */
  /* Reports                                  */
  /* -------------------------------------------------------------------------- */
  Future<Either<Failure, Report>> getOrdersReport(PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, List<TopReservation>>> getTopReservations(
      PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, int>> getEmployeesCount(PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, int>> getBranchsCount(PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, int>> getCustomersCount(PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, int>> getServicesCount(PaginationRequest request);

  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, SystemServicesReport>> getSerivcesReport();
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, List<BranchReport>>> branchsReport(
      PaginationRequest request);

  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, HomeAnalysis>> getHomeAnalysis();
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, PaginationResult<AdminReport>>> getAdminReport(
      PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, List<OfferReport>>> offerReport();
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, List<SharableOfferReport>>> sharableOfferReport();
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, List<EmployeeOrdersReport>>> getEmployeeOrdersreport(
      PaginationRequest request);
  Future<Either<Failure, List<EmployeeOrdersReport>>>
      getCurrentEmployeeOrdersreport(PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, FinancialOrders>> ordersFinancials(
      PaginationRequest request);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, ReservationOrder>> getOrder(String id);

  /* -------------------------------------------------------------------------- */
  /* Receipt                                  */
  /* -------------------------------------------------------------------------- */
  Future<Either<Failure, OrderReceipt>> createReservationReceipt(
    String reservatiodId,
    String message,
  );
  Future<Either<Failure, PaginationResult<OrderReceipt>>> getReceipts(
      PaginationRequest request);
  Future<Either<Failure, OrderReceipt>> getReservationReceipt(
      String reservatiodId);
  Future<Either<Failure, List<OrderReceipt>>> getReservationRefundReceipt(
      String reservatiodId);
  /* -------------------------------------------------------------------------- */
  /* Gift Coupons                                */
  /* -------------------------------------------------------------------------- */
  Future<Either<Failure, GiftCoupon>> createGiftCoupon(
    String orderId,
    String customerId,
  );
  Future<Either<Failure, GiftCoupon>> updateCouponServices(
    String id,
    List<String> services,
  );
  Future<Either<Failure, GiftCoupon>> getGiftCoupon(String id);
  Future<Either<Failure, GiftCoupon>> getCouponByCode(String code);
  /* ------------------------------------ - ----------------------------------- */
  Future<Either<Failure, PaginationResult<Review>>> getMyReviews(
      PaginationRequest request
      );
      Future<Either<Failure, void>> deleteBranch(String branchId);
      Future<Either<Failure, void>> updateBranchActive(String branchId, bool isActive);
}