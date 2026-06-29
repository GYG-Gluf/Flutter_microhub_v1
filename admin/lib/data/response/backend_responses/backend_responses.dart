import 'package:json_annotation/json_annotation.dart';

part 'backend_responses.g.dart';

/* -------------------------------------------------------------------------- */
/*                           Authentication Response                          */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class AuthenticationResponse {
  final String? accessToken;
  final String? refreshToken;
  final String? userName;

  AuthenticationResponse(this.accessToken, this.refreshToken, this.userName);

  factory AuthenticationResponse.fromJson(Map<String, dynamic> json) =>
      _$AuthenticationResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                             Pagination Response                            */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class PaginationResponse {
  final int? total;
  final int? currentPage;
  final int? totalPages;
  final List<dynamic>? items;

  PaginationResponse(this.total, this.currentPage, this.totalPages, this.items);

  factory PaginationResponse.fromJson(Map<String, dynamic> json) =>
      _$PaginationResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                             Pagination Response                            */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class ExcelResponse {
  final String? url;

  ExcelResponse(
    this.url,
  );

  factory ExcelResponse.fromJson(Map<String, dynamic> json) =>
      _$ExcelResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                             Pagination Response                            */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class ExcelHistoryResponse {
  final String? id;
  final String? type;
  final String? link;
  final String? createdAt;

  ExcelHistoryResponse(
    this.id,
    this.type,
    this.link,
    this.createdAt,
  );

  factory ExcelHistoryResponse.fromJson(Map<String, dynamic> json) =>
      _$ExcelHistoryResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                               Branch Response                              */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class BranchResponse {
  final String? id;
  final String? name;
  final String? location;
  final String? image;

  factory BranchResponse.fromJson(Map<String, dynamic> json) =>
      _$BranchResponseFromJson(json);

  BranchResponse(this.id, this.name, this.location, this.image);
}

/* -------------------------------------------------------------------------- */
/*                               Branch Calendar                              */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class BranchCalendarResponse {
  final BranchResponse? branch;
  final List<String>? workingHours;
  final List<ReservationResponse>? reservations;

  factory BranchCalendarResponse.fromJson(Map<String, dynamic> json) =>
      _$BranchCalendarResponseFromJson(json);

  BranchCalendarResponse(
    this.branch,
    this.workingHours,
    this.reservations,
  );
}

/* -------------------------------------------------------------------------- */
/*                                 Working DAy                                */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class BranchWorkingDayResponse {
  final String? id;
  final String? dayOfWeek;
  final List<String>? workingHours;
  final BranchResponse? branch;

  BranchWorkingDayResponse(
    this.id,
    this.dayOfWeek,
    this.workingHours,
    this.branch,
  );
  factory BranchWorkingDayResponse.fromJson(Map<String, dynamic> json) =>
      _$BranchWorkingDayResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                           Payment Method Response                          */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class PaymentMethodResponse {
  final String? id;
  final String? methodEnglish;
  final String? methodArabic;
  final String? image;

  factory PaymentMethodResponse.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodResponseFromJson(json);
  PaymentMethodResponse(
      this.id, this.methodEnglish, this.methodArabic, this.image);
}

/* -------------------------------------------------------------------------- */
/*                              Service Response                              */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class ServiceResponse {
  final String? id;
  @JsonKey(name: "arabic_Name")
  final String? arabicName;
  @JsonKey(name: "english_Name")
  final String? englishName;
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "duration_Mins")
  final int? durationMins;
  final int? duration;
  @JsonKey(name: "rootosh_Number")
  final int? rootoshNumber;
  @JsonKey(name: "months_To_Expire")
  final int? monthsToExpire;
  final dynamic price;
  final String? imageUrl;
  final bool? isactive;
  @JsonKey(name: "deleted_at")
  final String? deletedAt;

  ServiceResponse(
    this.id,
    this.name,
    this.arabicName,
    this.englishName,
    this.durationMins,
    this.duration,
    this.rootoshNumber,
    this.monthsToExpire,
    this.price,
    this.imageUrl,
    this.isactive,
    this.deletedAt,
  );
  factory ServiceResponse.fromJson(Map<String, dynamic> json) =>
      _$ServiceResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                              Rootosh Response                              */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class RootoshResponse {
  final String? id;
  @JsonKey(name: "arabic_Name")
  final String? arabicName;
  @JsonKey(name: "english_Name")
  final String? englishName;
  @JsonKey(name: "description")
  final String? description;
  @JsonKey(name: "duration_Mins")
  final dynamic durationMins;
  @JsonKey(name: "duration")
  final dynamic duration;
  @JsonKey(name: "expireduration")
  final dynamic monthsToExpire;
  @JsonKey(name: "expirationDate")
  final String? expirationDate;
  final ServiceResponse? service;

  RootoshResponse(
    this.id,
    this.arabicName,
    this.englishName,
    this.description,
    this.durationMins,
    this.duration,
    this.monthsToExpire,
    this.expirationDate,
    this.service,
  );
  factory RootoshResponse.fromJson(Map<String, dynamic> json) =>
      _$RootoshResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                              Employee Position                             */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class EmployeePositionResponse {
  final String? id;
  final String? postion;
  final String? positionInEnglish;
  final String? positionInArabic;

  factory EmployeePositionResponse.fromJson(Map<String, dynamic> json) =>
      _$EmployeePositionResponseFromJson(json);

  EmployeePositionResponse(
      this.id, this.postion, this.positionInEnglish, this.positionInArabic);
}

/* -------------------------------------------------------------------------- */
/*                                Employee Type                               */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class EmployeeTypeResponse {
  final String? id;
  final int? usersCount;
  final String? typeEnglish;
  final String? typeArabic;

  factory EmployeeTypeResponse.fromJson(Map<String, dynamic> json) =>
      _$EmployeeTypeResponseFromJson(json);

  EmployeeTypeResponse(
      this.id, this.usersCount, this.typeEnglish, this.typeArabic);
}

/* -------------------------------------------------------------------------- */
/*                              Employee Response                             */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class EmployeeResponse {
  final String? id;
  @JsonKey(name: "username")
  final String? username;
  @JsonKey(name: "english_Name")
  final String? arName;
  @JsonKey(name: "arabic_Name")
  final String? enName;
  final String? role;
  final String? image;
  final dynamic workingHours;
  final String? email;
  final String? countryCode;
  final String? phoneNumber;

  final String? status;
  final int? completedOrdersCount;
  final double? totalReviews;
  final double? newestAvgRating;
  final double? oldestAvgRating;

  final BranchResponse? branch;
  final EmployeePositionResponse? position;
  final EmployeeTypeResponse? employeeType;
  final bool? isactive;
  @JsonKey(name: "deleted_at")
  final String? deletedAt;

  factory EmployeeResponse.fromJson(Map<String, dynamic> json) =>
      _$EmployeeResponseFromJson(json);

  EmployeeResponse(
    this.id,
    this.username,
    this.arName,
    this.enName,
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
    this.employeeType,
    this.isactive,
    this.deletedAt,
  );
}

/* -------------------------------------------------------------------------- */
/*                               Offer Response                               */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class OfferResponse {
  final String? id;
  final String? offerName;
  final String? startDateTime;
  final String? endDateTime;
  final dynamic discountPercentage; // String or double or int ???
  final bool? isActive;
  final List<ServiceResponse>? services;
  final List<BranchResponse>? branches;

  OfferResponse(
    this.id,
    this.offerName,
    this.startDateTime,
    this.endDateTime,
    this.discountPercentage,
    this.isActive,
    this.services,
    this.branches,
  );

  factory OfferResponse.fromJson(Map<String, dynamic> json) =>
      _$OfferResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                                 Reservation                                */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class ReservationResponse {
  final String? id;
  @JsonKey(name: "start_Time")
  final String? startTime;
  @JsonKey(name: "end_Time")
  final String? endTime;
  @JsonKey(name: "deposit_Content")
  final String? depositContent;
  final dynamic totalPrice;
  final dynamic deposit;
  final BranchResponse? branch;
  final CustomerResponse? customer;
  final List<ServiceResponse>? services;
  final List<RootoshResponse>? rootoshes;

  ReservationResponse(
    this.id,
    this.startTime,
    this.endTime,
    this.totalPrice,
    this.deposit,
    this.depositContent,
    this.branch,
    this.customer,
    this.services,
    this.rootoshes,
  );

  factory ReservationResponse.fromJson(Map<String, dynamic> json) =>
      _$ReservationResponseFromJson(json);
}

@JsonSerializable()
class CreatedReservationResponse {
  final ReservationResponse? reservation;

  CreatedReservationResponse(this.reservation);

  factory CreatedReservationResponse.fromJson(Map<String, dynamic> json) =>
      _$CreatedReservationResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                          Forget Password Response                          */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class ForgetPasswordResponse {
  final String? message;
  final String? resetToken;

  ForgetPasswordResponse(this.message, this.resetToken);

  factory ForgetPasswordResponse.fromJson(Map<String, dynamic> json) =>
      _$ForgetPasswordResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                             Time Slot Response                             */
/* -------------------------------------------------------------------------- */

@JsonSerializable()
class TimeSlotResponse {
  final String? startTime;
  final String? endTime;
  final int? day;
  final int? month;
  final int? year;
  final int? duration;

  TimeSlotResponse(this.startTime, this.endTime, this.day, this.month,
      this.year, this.duration);
  factory TimeSlotResponse.fromJson(Map<String, dynamic> json) =>
      _$TimeSlotResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                              Active Time Slot                              */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class ActiveTimeSlotResponse {
  final String? id;
  @JsonKey(name: "start_Time")
  final String? startTime;
  @JsonKey(name: "end_Time")
  final String? endTime;
  final OrderResponse? order;
  final CustomerResponse? customer;

  ActiveTimeSlotResponse(
    this.id,
    this.startTime,
    this.endTime,
    this.order,
    this.customer,
  );
  factory ActiveTimeSlotResponse.fromJson(Map<String, dynamic> json) =>
      _$ActiveTimeSlotResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                              Cutomer Response                              */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class CustomerResponse {
  final String? id;
  final int? orderCount;
  final int? reservationCount;
  @JsonKey(name: "country_Code")
  final String? countryCode;
  final String? phoneNumber;
  final String? fullName;
  final String? name;
  final String? dateOfBirth;
  final String? rootoshesexpirationDate;
  final List<RootoshResponse>? lastRootoshes;

  CustomerResponse(
    this.id,
    this.orderCount,
    this.reservationCount,
    this.countryCode,
    this.phoneNumber,
    this.fullName,
    this.name,
    this.dateOfBirth,
    this.rootoshesexpirationDate,
    this.lastRootoshes,
  );

  factory CustomerResponse.fromJson(Map<String, dynamic> json) =>
      _$CustomerResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                                    Order                                   */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class OrderResponse {
  final String? id;
  final String? date;
  final String? serviceEnglish;
  final String? serviceArabic;
  final dynamic orderInvoice;
  final bool? isReviewed;
  final String? status;
  final String? offerId;
  final String? sharableOfferId;
  final String? couponId;
  @JsonKey(name: "image_order_refund_reason")
  final String? refundReason;
  @JsonKey(name: "image_order_refund")
  final String? refundReceipt;
  @JsonKey(name: "image_order_payment_status_Url")
  final String? confirmPayemntReceipt;
  final String? paymentStatus;
  final String? assignedAt;
  final String? startWorkingAt;
  final PaymentMethodResponse? payment;
  final ReservationResponse? reservation;
  final CustomerResponse? customer;
  final BranchResponse? branch;
  final EmployeeResponse? artist;
  final EmployeeResponse? confirmedBy;
  final UserResponse? createdBy;
  final String? colorCode;

  OrderResponse(
    this.id,
    this.date,
    this.serviceEnglish,
    this.serviceArabic,
    this.orderInvoice,
    this.offerId,
    this.sharableOfferId,
    this.couponId,
    this.refundReason,
    this.refundReceipt,
    this.confirmPayemntReceipt,
    this.isReviewed,
    this.status,
    this.paymentStatus,
    this.assignedAt,
    this.startWorkingAt,
    this.payment,
    this.reservation,
    this.customer,
    this.branch,
    this.artist,
    this.confirmedBy,
    this.createdBy,
    this.colorCode,
  );
  factory OrderResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderResponseFromJson(json);
}

@JsonSerializable()
class ServicesReportResponse {
  final String? id;
  final String? imageUrl;
  final String? arabic_Name;
  final String? english_Name;
  final String? price;
  final int? duration_Mins;
  final int? rootosh_Number;
  final int? months_To_Expire;
  final int? reservationCount;

  ServicesReportResponse(
    this.arabic_Name,
    this.duration_Mins,
    this.imageUrl,
    this.english_Name,
    this.id,
    this.months_To_Expire,
    this.price,
    this.reservationCount,
    this.rootosh_Number,
  );
  factory ServicesReportResponse.fromJson(Map<String, dynamic> json) =>
      _$ServicesReportResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                                Payment Getaway Report                               */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class PaymentGetawayReportResponse {
  final String? paymentId;
  final String? methodName;
  final String? methodImage;
  final String? numberOfTransactions;
  final double? totalIncome;
  final double? totalRefund;

  PaymentGetawayReportResponse(
    this.paymentId,
    this.methodName,
    this.methodImage,
    this.numberOfTransactions,
    this.totalIncome,
    this.totalRefund,
  );
  factory PaymentGetawayReportResponse.fromJson(Map<String, dynamic> json) =>
      _$PaymentGetawayReportResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                                Order Receipt                               */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class OrderReceiptResponse {
  final String? id;
  final String? message;
  final String? generatedAt;
  final String? reservationTimeSlot;
  final dynamic discount;
  final dynamic totalPayment;
  final dynamic remaining;
  final OrderResponse? order;
  final List<ServiceResponse>? paymentForServices;

  OrderReceiptResponse(
    this.id,
    this.message,
    this.generatedAt,
    this.reservationTimeSlot,
    this.totalPayment,
    this.discount,
    this.remaining,
    this.order,
    this.paymentForServices,
  );

  factory OrderReceiptResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderReceiptResponseFromJson(json);
}

@JsonSerializable()
class CreatedReceiptResponse {
  final OrderReceiptResponse? receipt;

  CreatedReceiptResponse(this.receipt);

  factory CreatedReceiptResponse.fromJson(Map<String, dynamic> json) =>
      _$CreatedReceiptResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                                   Comment                                  */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class OrderCommentResponse {
  final String? id;
  final String? content;
  final String? imageBeforeUrl;
  final String? imageAfterUrl;
  final String? createdAt;
  final EmployeeResponse? employee;
  final List<ReviewResponse>? reviews;

  OrderCommentResponse(
    this.id,
    this.content,
    this.imageBeforeUrl,
    this.imageAfterUrl,
    this.createdAt,
    this.employee,
    this.reviews,
  );

  factory OrderCommentResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderCommentResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                               Report Response                              */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class ReportResponse {
  @JsonKey(name: "Pending")
  final int? pending;
  @JsonKey(name: "Reviewed")
  final int? reviewed;
  @JsonKey(name: "InQueue")
  final int? inQueue;
  @JsonKey(name: "Working")
  final int? working;
  @JsonKey(name: "Completed")
  final int? completed;
  @JsonKey(name: "Canceled")
  final int? canceled;

  ReportResponse(
    this.pending,
    this.reviewed,
    this.inQueue,
    this.working,
    this.completed,
    this.canceled,
  );

  factory ReportResponse.fromJson(Map<String, dynamic> json) =>
      _$ReportResponseFromJson(json);
}

@JsonSerializable()
class TopReservationResponse {
  final String? id;
  final String? orderId;
  final String? startTime;
  final String? endTime;
  final String? createdAt;
  final String? totalPrice;
  final String? deposit;
  final String? depositUrl;
  final CustomerResponse? customer;

  TopReservationResponse(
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

  factory TopReservationResponse.fromJson(Map<String, dynamic> json) =>
      _$TopReservationResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                                Home Analysis                               */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class HomeAnalysisResponse {
  final int? branchCount;
  final int? employeeCount;
  final int? customerCount;
  final int? serviceCount;
  final int? activeOffersCount;
  final int? activeSharableOffersCount;

  HomeAnalysisResponse(
    this.branchCount,
    this.employeeCount,
    this.customerCount,
    this.serviceCount,
    this.activeOffersCount,
    this.activeSharableOffersCount,
  );

  factory HomeAnalysisResponse.fromJson(Map<String, dynamic> json) =>
      _$HomeAnalysisResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                                Home Analysis                               */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class AdminReportResponse {
  final String? userId;
  final String? userName;
  final String? userEmail;
  final int? orderCount;
  final int? totalIncome;
  final int? totalRefund;

  AdminReportResponse(
    this.userId,
    this.userName,
    this.userEmail,
    this.orderCount,
    this.totalIncome,
    this.totalRefund,
  );

  factory AdminReportResponse.fromJson(Map<String, dynamic> json) =>
      _$AdminReportResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                               Service Report                               */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class SystemServicesReportResponse {
  @JsonKey(name: "totalRevenueForAllServices")
  final dynamic totalRevenue;
  final List<ServiceReportResponse>? services;

  SystemServicesReportResponse(this.totalRevenue, this.services);

  factory SystemServicesReportResponse.fromJson(Map<String, dynamic> json) =>
      _$SystemServicesReportResponseFromJson(json);
}

@JsonSerializable()
class ServiceReportResponse {
  @JsonKey(name: "service_id")
  final String? serviceId;
  @JsonKey(name: "service_arabic_name")
  final String? arName;
  @JsonKey(name: "service_english_name")
  final String? enName;
  @JsonKey(name: "service_price")
  final String? servicePrice;
  final String? usagecount;
  final String? customercount;
  final String? totalrevenue;

  ServiceReportResponse(
    this.serviceId,
    this.arName,
    this.enName,
    this.servicePrice,
    this.usagecount,
    this.customercount,
    this.totalrevenue,
  );

  factory ServiceReportResponse.fromJson(Map<String, dynamic> json) =>
      _$ServiceReportResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                                Branch Report                               */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class BranchReportResponse {
  final String? branchId;
  final String? branchName;
  final String? location;
  final double? totalDeposits;
  final double? totalRemaining;

  BranchReportResponse(
    this.branchId,
    this.branchName,
    this.location,
    this.totalDeposits,
    this.totalRemaining,
  );

  factory BranchReportResponse.fromJson(Map<String, dynamic> json) =>
      _$BranchReportResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                                Offers Report                               */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class OfferReportResponse {
  @JsonKey(name: "offer_id")
  final String? offerId;
  @JsonKey(name: "offer_offerName")
  final String? name;
  @JsonKey(name: "offer_startDateTime")
  final String? startDateTime;
  @JsonKey(name: "offer_endDateTime")
  final String? enddateTime;
  @JsonKey(name: "offer_discountPercentage")
  final String? discount;
  @JsonKey(name: "offer_usageCount")
  final String? totalRevenue;
  @JsonKey(name: "totalrevenue")
  final int? usageCount;

  OfferReportResponse(
    this.offerId,
    this.name,
    this.startDateTime,
    this.enddateTime,
    this.discount,
    this.totalRevenue,
    this.usageCount,
  );

  factory OfferReportResponse.fromJson(Map<String, dynamic> json) =>
      _$OfferReportResponseFromJson(json);
}

@JsonSerializable()
class SharableOfferReportResponse {
  @JsonKey(name: "sharableOffer_id")
  final String? offerId;
  @JsonKey(name: "sharableOffer_offerName")
  final String? name;
  @JsonKey(name: "sharableOffer_startDateTime")
  final String? startDateTime;
  @JsonKey(name: "sharableOffer_endDateTime")
  final String? enddateTime;
  @JsonKey(name: "sharableOffer_discountPercentage")
  final String? discount;
  @JsonKey(name: "sharableOffer_usageCount")
  final String? totalRevenue;
  @JsonKey(name: "totalrevenue")
  final int? usageCount;

  SharableOfferReportResponse(
    this.offerId,
    this.name,
    this.startDateTime,
    this.enddateTime,
    this.discount,
    this.totalRevenue,
    this.usageCount,
  );

  factory SharableOfferReportResponse.fromJson(Map<String, dynamic> json) =>
      _$SharableOfferReportResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                               Order Financial                              */
/* -------------------------------------------------------------------------- */

@JsonSerializable()
class FinancialOrdersResponse {
  final String? totalRevenue;
  final ReportResponse? orderStatusCounts;
  final List<OrderFinancialResponse>? orderReports;

  FinancialOrdersResponse(
    this.totalRevenue,
    this.orderStatusCounts,
    this.orderReports,
  );

  factory FinancialOrdersResponse.fromJson(Map<String, dynamic> json) =>
      _$FinancialOrdersResponseFromJson(json);
}

@JsonSerializable()
class OrderFinancialResponse {
  final String? orderId;
  final String? paymentStatus;
  final String? status;
  final double? refundAmount;
  final double? revenue;

  OrderFinancialResponse(
    this.orderId,
    this.paymentStatus,
    this.status,
    this.refundAmount,
    this.revenue,
  );

  factory OrderFinancialResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderFinancialResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                                    User                                    */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class UserResponse {
  final String? id;
  final String? username;
  final String? email;
  final String? role;
  final String? image;

  UserResponse(this.id, this.username, this.email, this.role, this.image);
  factory UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                           Employee Orders Report                           */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class EmployeeOrdersResponse {
  final String? userId;
  final String? username;
  final String? email;
  final String? role;
  final String? orderCount;
  final String? branchName;
  final String? branchId;

  EmployeeOrdersResponse(this.userId, this.username, this.email, this.role,
      this.orderCount, this.branchName, this.branchId);

  factory EmployeeOrdersResponse.fromJson(Map<String, dynamic> json) =>
      _$EmployeeOrdersResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                               Review Builder                               */
/* -------------------------------------------------------------------------- */

@JsonSerializable()
class ReviewResponse {
  final String? id;
  final int? rating;

  final String? imageOrder; // before : after
  final String? commentBefore;
  final String? commenAfter;
  final UserResponse? reviewer;
  final UserResponse? artist;

  ReviewResponse(
    this.id,
    this.rating,
    this.imageOrder,
    this.commentBefore,
    this.commenAfter,
    this.reviewer,
    this.artist,
  );
  factory ReviewResponse.fromJson(Map<String, dynamic> json) =>
      _$ReviewResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                                 Gift Coupon                                */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class GiftCouponResponse {
  final String? id;
  final String? couponCode;
  final String? createdAt;
  final String? startDateTime;
  final String? endDateTime;
  final bool? isRedeemed;
  final int? totalServicesCount;
  final int? remainingServicesCount;
  final int? usedServicesCount;
  final int? giftedServices;
  final OfferResponse? sharableOffer;
  final CustomerResponse? ownedBy;
  final List<ServiceResponse>? services;
  final List<ServiceResponse>? leftServices;
  final List<ServiceResponse>? usedServices;

  GiftCouponResponse(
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
    this.services,
    this.leftServices,
    this.usedServices,
  );

  factory GiftCouponResponse.fromJson(Map<String, dynamic> json) =>
      _$GiftCouponResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                            Order Action History                            */
/* -------------------------------------------------------------------------- */

@JsonSerializable()
class OrderActionResponse {
  final String? id;
  final String? actionAr;
  final String? actionEn;
  final String? createdAt;
  final BranchResponse? branch;
  final UserResponse? createdBy;
  // final OrderResponse? order;

  OrderActionResponse(
    this.id,
    this.actionAr,
    this.actionEn,
    this.createdAt,
    this.branch,
    this.createdBy,
  );

  factory OrderActionResponse.fromJson(Map<String, dynamic> json) =>
      _$OrderActionResponseFromJson(json);
}

/* -------------------------------------------------------------------------- */
/*                                Search Filter                               */
/* -------------------------------------------------------------------------- */

@JsonSerializable()
class SearchFilterResponse {
  final List<CustomerResponse>? customers;
  final List<OrderResponse>? orders;
  // final OrderResponse? order;

  SearchFilterResponse(this.customers, this.orders);

  factory SearchFilterResponse.fromJson(Map<String, dynamic> json) =>
      _$SearchFilterResponseFromJson(json);
}
