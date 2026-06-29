import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/data/local/system_lookup.dart';
import 'package:flutter/material.dart';

/* -------------------------------------------------------------------------- */
/* Authentication                                                             */
/* -------------------------------------------------------------------------- */

class AuthenticationResult {
  final String accessToken;
  final String refreshToken;
  final String name;

  AuthenticationResult(this.accessToken, this.refreshToken, this.name);
}

/* -------------------------------------------------------------------------- */
/* Branch                                                                     */
/* -------------------------------------------------------------------------- */
class Branch {
  final String id;
  final String name;
  final String location;
  final String image;
  
  // تم إضافة المتغيرات الجديدة هنا
  bool? isActive; 
  DateTime? deletedAt; 

  // تم تعديل الـ Constructor لاستقبال المتغيرات الجديدة
  Branch(this.id, this.name, this.location, this.image, {this.isActive, this.deletedAt});
}

/* -------------------------------------------------------------------------- */
/* Branch Calendar                                                            */
/* -------------------------------------------------------------------------- */
class BranchCalendar {
  final Branch? branch;
  final List<dynamic> workingHours;
  final List<Reservation> reservations;

  BranchCalendar(
    this.branch,
    this.workingHours,
    this.reservations,
  );
}

/* -------------------------------------------------------------------------- */
/* Branch Working Day                                                         */
/* -------------------------------------------------------------------------- */
class BranchWorkingDay {
  final String id;
  final int dayId;
  final WeekDay weekDay;
  final List<dynamic> workingHours;

  BranchWorkingDay(this.id, this.dayId, this.weekDay, this.workingHours);
}

/* -------------------------------------------------------------------------- */
/* System Service                                                             */
/* -------------------------------------------------------------------------- */
class SystemService {
  final String id;
  String arName;
  String enName;
  String imageUrl;
  Duration duration;
  int rootoshNumber;
  int monthsToExpire;
  double price;
  bool? isActive;
  DateTime? deletedAt;

  SystemService(
    this.id,
    this.arName,
    this.enName,
    this.imageUrl,
    this.duration,
    this.rootoshNumber,
    this.monthsToExpire,
    this.price, {
    this.isActive,
    this.deletedAt,
  });
}

/* -------------------------------------------------------------------------- */
/* Rootosh                                                                    */
/* -------------------------------------------------------------------------- */
class Rootosh {
  final String id;
  String arName;
  String enName;
  String description;
  Duration duration;
  int monthsToExpire;
  DateTime expirationDate;
  final SystemService? service;

  Rootosh(
    this.id,
    this.arName,
    this.enName,
    this.description,
    this.duration,
    this.monthsToExpire,
    this.expirationDate,
    this.service,
  );
}

/* -------------------------------------------------------------------------- */
/* Offer                                                                      */
/* -------------------------------------------------------------------------- */
class Offer {
  final String id;
  String arName;
  String enName;
  bool isActive;
  double percentage;

  DateTime startDateTime;
  DateTime endDateTime;

  List<Branch> branches;
  List<SystemService> services;

  double get totalPrice => services.isEmpty
      ? Constants.zeroD
      : services.map((s) => s.price).reduce((a, b) => a + b);

  Offer(
    this.id,
    this.arName,
    this.enName,
    this.isActive,
    this.percentage,
    this.startDateTime,
    this.endDateTime,
    this.branches,
    this.services,
  );
}

/* -------------------------------------------------------------------------- */
/* User                                                                       */
/* -------------------------------------------------------------------------- */
class User {
  final String id;
  final String username;
  final String email;
  final String image;
  final UserRole role;

  User(this.id, this.username, this.email, this.image, this.role);
}

/* -------------------------------------------------------------------------- */
/* Pagination Result                                                          */
/* -------------------------------------------------------------------------- */
class PaginationResult<T> {
  final int total;
  final int currentPage;
  final int totalPages;
  final List<T> items;

  PaginationResult(this.total, this.currentPage, this.totalPages, this.items);
}

/* -------------------------------------------------------------------------- */
/* UnPagination Result                                                        */
/* -------------------------------------------------------------------------- */
class UnPaginationResult<T> {
  final int total;
  final int? currentPage;
  final int? totalPages;
  final List<T> items;

  UnPaginationResult(this.total, this.currentPage, this.totalPages, this.items);
}

/* -------------------------------------------------------------------------- */
/* Employee Type                                                              */
/* -------------------------------------------------------------------------- */
class EmployeeType {
  final String id;
  int usersCount;
  String arName;
  String enName;

  EmployeeType(this.id, this.usersCount, this.enName, this.arName);
}

/* -------------------------------------------------------------------------- */
/* Employee Position                                                          */
/* -------------------------------------------------------------------------- */
class EmployeePosition {
  final String id;
  UserRole role;
  String positionInEnglish;
  String positionInArabic;

  EmployeePosition(
      this.id, this.role, this.positionInEnglish, this.positionInArabic);
}

/* -------------------------------------------------------------------------- */
/* Payment Position                                                           */
/* -------------------------------------------------------------------------- */
class PaymentMethod {
  final String id;
  String arName;
  String enName;
  String image;

  PaymentMethod(this.id, this.enName, this.arName, this.image);
}

/* -------------------------------------------------------------------------- */
/* Employee                                                                   */
/* -------------------------------------------------------------------------- */
class Employee {
  final String id;
  String arName;
  String enName;
  String image;
  String role;
  String workingHours;
  String email;
  String countryCode;
  String phoneNumber;

  String status;
  int completedOrdersCount;
  double totalReviews;
  double newestAvgRating;
  double oldestAvgRating;

  Branch? branch;
  EmployeePosition? position;
  EmployeeType? type;
  bool? isActive;
  DateTime? deletedAt;

  String get formattedPhone => "$countryCode $phoneNumber";

  Employee(
    this.id,
    this.enName,
    this.arName,
    this.role,
    this.image,
    this.workingHours,
    this.email,
    this.countryCode,
    this.phoneNumber,
    this.status,
    this.completedOrdersCount,
    this.totalReviews,
    this.newestAvgRating,
    this.oldestAvgRating,
    this.branch,
    this.position,
    this.type, {
    this.isActive,
    this.deletedAt,
  });
}

/* -------------------------------------------------------------------------- */
/* Report Chart Result                                                        */
/* -------------------------------------------------------------------------- */
class ReportChart {
  final int percent;
  final String label;
  final Color color;

  ReportChart(this.percent, this.label, this.color);
}

/* -------------------------------------------------------------------------- */
/* Reservation                                                                */
/* -------------------------------------------------------------------------- */
class Reservation {
  final String id;
  DateTime startTime;
  DateTime endTime;
  String depositContent;
  double totalPrice;
  double deposit;
  Branch? branch;
  Customer? customer;
  List<SystemService> services;
  List<Rootosh> rootosh;

  Reservation(
    this.id,
    this.startTime,
    this.endTime,
    this.totalPrice,
    this.deposit,
    this.depositContent,
    this.customer,
    this.branch,
    this.services,
    this.rootosh,
  );
}

/* -------------------------------------------------------------------------- */
/* Order                                                                      */
/* -------------------------------------------------------------------------- */
class ReservationOrder {
  final String id;
  DateTime date;
  String serviceEnglish;
  String serviceArabic;
  String invoiceNumber;
  String? offerId;
  String? sharableOfferId;
  String? couponId;
  String? refundReason;
  String? refundReceipt;
  String? confirmPayemntReceipt;
  bool isReviewed;
  DateTime? startedWorkingAt;
  DateTime? assignedAt;
  PaymentMethod? paymentMethod;
  Employee? artist;
  Employee? confirmedBy;
  OrderStatus? status;
  Reservation? reservation;
  OrderPaymentStatus? paymentStatus;
  Customer? customer;
  Branch? branch;
  User? createdBy;
  String? colorCode;

  ReservationOrder(
    this.id,
    this.date,
    this.serviceEnglish,
    this.serviceArabic,
    this.invoiceNumber,
    this.offerId,
    this.sharableOfferId,
    this.couponId,
    this.refundReason,
    this.refundReceipt,
    this.confirmPayemntReceipt,
    this.isReviewed,
    this.startedWorkingAt,
    this.assignedAt,
    this.status,
    this.paymentStatus,
    this.reservation,
    this.artist,
    this.customer,
    this.branch,
    this.createdBy,
    this.confirmedBy,
    this.paymentMethod,
    this.colorCode,
  );
}

/* -------------------------------------------------------------------------- */
/* Order Receipt                                                              */
/* -------------------------------------------------------------------------- */
class OrderReceipt {
  final String id;
  final String message;
  final String reservationTimeSlot;
  final double discount;
  final double totalPayment;
  final double remaining;
  final DateTime generatedAt;
  DateTime orderDate = DateTime.now().toUtc();
  bool showPrices = true;
  ReservationOrder? order;
  final List<SystemService> services;

  OrderReceipt(
    this.id,
    this.message,
    this.reservationTimeSlot,
    this.totalPayment,
    this.discount,
    this.remaining,
    this.generatedAt,
    // this.timeSlot,
    this.order,
    this.services,
  );
}

/* -------------------------------------------------------------------------- */
/* Payment Getaway Report                                                     */
/* -------------------------------------------------------------------------- */
class PaymentGetawayReport {
  final String paymentId;
  final String methodName;
  final String? methodImage;
  final String numberOfTransactions;
  final double totalIncome;
  final double totalRefund;

  PaymentGetawayReport(
    this.paymentId,
    this.methodName,
    this.methodImage,
    this.numberOfTransactions,
    this.totalIncome,
    this.totalRefund,
  );
}

/* -------------------------------------------------------------------------- */
/* Services Report                                                            */
/* -------------------------------------------------------------------------- */
class ServicesReport {
  final String id;
  final String imageUrl;
  final String arabic_Name;
  final String english_Name;
  final String price;
  final int duration_Mins;
  final int rootosh_Number;
  final int months_To_Expire;
  final int reservationCount;

  ServicesReport(
    this.id,
    this.arabic_Name,
    this.duration_Mins,
    this.imageUrl,
    this.english_Name,
    this.months_To_Expire,
    this.price,
    this.reservationCount,
    this.rootosh_Number,
  );
}

/* -------------------------------------------------------------------------- */
/* Time Slot                                                                  */
/* -------------------------------------------------------------------------- */
class TimeSlot {
  final DateTime from;
  final DateTime to;
  int duration;

  TimeSlot(this.from, this.to, this.duration);

  TimeSlot copyWith({DateTime? from, DateTime? to, int? duration}) {
    return TimeSlot(
      from ?? this.from,
      to ?? this.to,
      duration ?? this.duration,
    );
  }
}

/* -------------------------------------------------------------------------- */
/* Active Time Slot                                                           */
/* -------------------------------------------------------------------------- */
class ActiveTimeSlot {
  final String id;
  final DateTime from;
  final DateTime to;
  final ReservationOrder? order;
  final Customer? customer;

  ActiveTimeSlot(
    this.id,
    this.from,
    this.to,
    this.order,
    this.customer,
  );
}

/* -------------------------------------------------------------------------- */
/* Cutomer                                                                    */
/* -------------------------------------------------------------------------- */

class Customer {
  final String id;
  final int orderCount;
  final String countryCode;
  final String phoneNumber;
  final String fullName;
  final String name;
  final DateTime dateOfBirth;
  final DateTime rootoshesexpirationDate;
  final List<Rootosh> lastRootoshes;

  Customer(
    this.id,
    this.orderCount,
    this.countryCode,
    this.phoneNumber,
    this.fullName,
    this.name,
    this.dateOfBirth,
    this.rootoshesexpirationDate,
    this.lastRootoshes,
  );
}

/* -------------------------------------------------------------------------- */
/* Comment                                                                    */
/* -------------------------------------------------------------------------- */
class OrderComment {
  final String id;
  String content;
  String imageBeforeUrl;
  String imageAfterUrl;
  DateTime createdAt;
  Employee? employee;
  List<Review> reviews;

  OrderComment(
    this.id,
    this.content,
    this.imageBeforeUrl,
    this.imageAfterUrl,
    this.createdAt,
    this.employee,
    this.reviews,
  );
}

/* -------------------------------------------------------------------------- */
/* Report                                                                     */
/* -------------------------------------------------------------------------- */

class Report {
  final int pending;
  final int reviewed;
  final int inQueue;
  final int working;
  final int completed;
  final int canceled;

  Report(
    this.pending,
    this.reviewed,
    this.inQueue,
    this.working,
    this.completed,
    this.canceled,
  );
}

/* -------------------------------------------------------------------------- */
/* Home Analysis                                                              */
/* -------------------------------------------------------------------------- */
class HomeAnalysis {
  final int branchCount;
  final int employeeCount;
  final int customerCount;
  final int serviceCount;
  final int activeOffersCount;
  final int activeSharableOffersCount;

  HomeAnalysis(
    this.branchCount,
    this.employeeCount,
    this.customerCount,
    this.serviceCount,
    this.activeOffersCount,
    this.activeSharableOffersCount,
  );
}

/* -------------------------------------------------------------------------- */
/* Admin Report                                                               */
/* -------------------------------------------------------------------------- */
class AdminReport {
  final String userId;
  final String userName;
  final String userEmail;
  final int orderCount; //
  final int totalIncome;
  final int totalRefund;

  AdminReport(
    this.userId,
    this.userName,
    this.userEmail,
    this.orderCount,
    this.totalIncome,
    this.totalRefund,
  );
}

/* -------------------------------------------------------------------------- */
/* Top reservation                                                            */
/* -------------------------------------------------------------------------- */
class TopReservation {
  final String id;
  final String orderId;
  final DateTime startTime;
  final DateTime endTime;
  final DateTime createdAt;
  final String totalPrice;
  final String deposit;
  final String depositUrl;
  final Customer? customer;

  TopReservation(
    this.id,
    this.orderId,
    this.startTime,
    this.endTime,
    this.createdAt,
    this.totalPrice,
    this.deposit,
    this.depositUrl,
    this.customer,
  );
}

/* -------------------------------------------------------------------------- */
/* Service Report                                                             */
/* -------------------------------------------------------------------------- */
class SystemServicesReport {
  final String totalRevenue;
  final List<ServiceReport> services;

  SystemServicesReport(this.totalRevenue, this.services);
}

class ServiceReport {
  final String serviceId;
  final String arName;
  final String enName;
  final String servicePrice;
  final String usagecount;
  final String customercount;
  final String totalrevenue;

  ServiceReport(
    this.serviceId,
    this.arName,
    this.enName,
    this.servicePrice,
    this.usagecount,
    this.customercount,
    this.totalrevenue,
  );
}

/* -------------------------------------------------------------------------- */
/* Branch Report                                                              */
/* -------------------------------------------------------------------------- */
class BranchReport {
  final String branchId;
  final String branchName;
  final String location;
  final double totalDeposits;
  final double totalRemaining;

  BranchReport(
    this.branchId,
    this.branchName,
    this.location,
    this.totalDeposits,
    this.totalRemaining,
  );
}

/* -------------------------------------------------------------------------- */
/* Offers Report                                                              */
/* -------------------------------------------------------------------------- */
class OfferReport {
  final String offerId;
  final String name;
  final String startDateTime;
  final String enddateTime;
  final String discount;
  final String totalRevenue;
  final int usageCount;

  OfferReport(
    this.offerId,
    this.name,
    this.startDateTime,
    this.enddateTime,
    this.discount,
    this.totalRevenue,
    this.usageCount,
  );
}

class SharableOfferReport {
  final String offerId;
  final String name;
  final String startDateTime;
  final String enddateTime;
  final String discount;
  final String totalRevenue;
  final int usageCount;

  SharableOfferReport(
    this.offerId,
    this.name,
    this.startDateTime,
    this.enddateTime,
    this.discount,
    this.totalRevenue,
    this.usageCount,
  );
}

/* -------------------------------------------------------------------------- */
/* Order Financial                                                            */
/* -------------------------------------------------------------------------- */
class FinancialOrders {
  final String totalRevenue;
  final Report? orderStatusCounts;
  final List<OrderFinancial> orderReports;

  FinancialOrders(
    this.totalRevenue,
    this.orderStatusCounts,
    this.orderReports,
  );
}

class OrderFinancial {
  final String orderId;
  final String paymentStatus;
  final String status;
  final double refundAmount;
  final double revenue;

  OrderFinancial(
    this.orderId,
    this.paymentStatus,
    this.status,
    this.refundAmount,
    this.revenue,
  );
}

/* -------------------------------------------------------------------------- */
/* Employee Orders Report                                                     */
/* -------------------------------------------------------------------------- */
class EmployeeOrdersReport {
  final String userId;
  final String username;
  final String email;
  final String role;
  final String orderCount;
  final String branchName;
  final String branchId;

  EmployeeOrdersReport(this.userId, this.username, this.email, this.role,
      this.orderCount, this.branchName, this.branchId);
}

/* -------------------------------------------------------------------------- */
/* Employee Orders Report                                                     */
/* -------------------------------------------------------------------------- */
class ExcelReport {
  final String url;

  ExcelReport(
    this.url,
  );
}

class ExcelHistory {
  final String id;
  final String type;
  final String link;
  final String createdAt;

  ExcelHistory(
    this.id,
    this.type,
    this.link,
    this.createdAt,
  );
}

/* -------------------------------------------------------------------------- */
/* Review                                                                     */
/* -------------------------------------------------------------------------- */
class Review {
  final String id;
  final int rating;

  final String imageOrder; // before : after
  final String commentBefore;
  final String commenAfter;
  final User? viewer;
  final User? artist;

  Review(
    this.id,
    this.rating,
    this.imageOrder,
    this.commentBefore,
    this.commenAfter,
    this.viewer,
    this.artist,
  );
}

/* -------------------------------------------------------------------------- */
/* Gift Coupon                                                                */
/* -------------------------------------------------------------------------- */

class GiftCoupon {
  final String id;
  final String couponCode;
  final String createdAt;
  final String startDateTime;
  final String endDateTime;
  final bool isRedeemed;
  final int totalServicesCount;
  final int remainingServicesCount;
  final int usedServicesCount;
  final int giftedServices;
  final Offer? sharableOffer;
  final Customer? ownedBy;
  final List<SystemService> allServices;
  final List<SystemService> leftServices;
  final List<SystemService> usedServices;

  GiftCoupon(
    this.id,
    this.couponCode,
    this.createdAt,
    this.startDateTime,
    this.endDateTime,
    this.isRedeemed,
    this.totalServicesCount,
    this.remainingServicesCount,
    this.usedServicesCount,
    this.giftedServices,
    this.sharableOffer,
    this.ownedBy,
    this.allServices,
    this.leftServices,
    this.usedServices,
  );
}

/* -------------------------------------------------------------------------- */
/* Order Action History                                                       */
/* -------------------------------------------------------------------------- */

class OrderAction {
  final String id;
  final String arAction;
  final String enAction;
  final DateTime createdAt;
  final User? createdBy;
  final Branch? branch;
  // final ReservationOrder? order;

  OrderAction(
    this.id,
    this.arAction,
    this.enAction,
    this.createdAt,
    this.branch,
    this.createdBy,
  );
}

class SearchFilter {
  final List<Customer> customers;
  final List<ReservationOrder> orders;

  SearchFilter(this.customers, this.orders);
}