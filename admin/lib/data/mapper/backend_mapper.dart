import 'package:easybook/app/app_enums.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/data/local/system_lookup.dart';
import 'package:flutter/material.dart';

import '../../domain/models/backend_models.dart';
import '../response/backend_responses/backend_responses.dart';

SystemLookUp get _lookup => instance<SystemLookUp>();

/* -------------------------------------------------------------------------- */
/*                               Authentication                               */
/* -------------------------------------------------------------------------- */
extension NunNullAuthentication on AuthenticationResponse? {
  AuthenticationResult toDomain() => AuthenticationResult(
        this?.accessToken ?? Constants.empty,
        this?.refreshToken ?? Constants.empty,
        this?.userName ?? Constants.empty,
      );
}

/* -------------------------------------------------------------------------- */
/*                                   Branch                                   */
/* -------------------------------------------------------------------------- */
extension NunNullBranch on BranchResponse? {
  Branch toDomain() => Branch(
        this?.id ?? Constants.empty,
        this?.name ?? Constants.empty,
        this?.location ?? Constants.empty,
        this?.image ?? Constants.empty,
      );
}

/* -------------------------------------------------------------------------- */
/*                               Branch Calendar                              */
/* -------------------------------------------------------------------------- */
extension NunNullBranchCalendarResponse on BranchCalendarResponse? {
  BranchCalendar toDomain() => BranchCalendar(
        this?.branch?.toDomain(),
        this
                ?.workingHours
                ?.map((hour) => TimeOfDay.fromDateTime(DateTime.parse(hour)))
                .toList() ??
            [],
        this?.reservations?.map((item) => item.toDomain()).toList() ?? [],
      );
}

/* -------------------------------------------------------------------------- */
/*                                 Workind Day                                */
/* -------------------------------------------------------------------------- */
extension NunNullBranchWorkingDayResponse on BranchWorkingDayResponse? {
  BranchWorkingDay toDomain() => BranchWorkingDay(
        (this?.id).orEmpty(),
        weekDay.id,
        weekDay,
        this?.workingHours?.map((hour) => getPeriod(hour)).toList() ?? [],
      );

  WeekDay get weekDay => _lookup.days.firstWhere((day) =>
      day.enFullName.toLowerCase() ==
      ((this?.dayOfWeek).orEmpty().toLowerCase()));

  TimeOfDay getPeriod(String value) {
    final parts = value.split(":");
    if (parts.isNotEmpty) {
      int hour = int.parse(parts[0]);
      int minute = int.parse(parts[1]);
      return TimeOfDay(hour: hour, minute: minute);
    }
    return const TimeOfDay(hour: 0, minute: 0);
  }
}

/* -------------------------------------------------------------------------- */
/*                                   Service                                  */
/* -------------------------------------------------------------------------- */
extension NunNullService on ServiceResponse? {
  SystemService toDomain() => SystemService(
        this?.id ?? Constants.empty,
        (this?.arabicName ?? this?.name).orEmpty(),
        (this?.englishName ?? this?.name).orEmpty(),
        this?.imageUrl ?? Constants.empty,
        Duration(
            minutes: this?.durationMins ?? this?.duration ?? Constants.zero),
        this?.rootoshNumber ?? Constants.zero,
        this?.monthsToExpire ?? Constants.zero,
        double.tryParse(this?.price.toString() ?? "0.0") ?? Constants.zeroD,
      );
}

/* -------------------------------------------------------------------------- */
/*                                    Offer                                   */
/* -------------------------------------------------------------------------- */
extension NunNullOffer on OfferResponse? {
  Offer toDomain() => Offer(
        this?.id ?? Constants.empty,
        this?.offerName ?? Constants.empty,
        this?.offerName ?? Constants.empty,
        this?.isActive ?? false,
        (double.tryParse(this?.discountPercentage.toString() ?? "0.0") ??
                Constants.zeroD) /
            100,
        this?.startDateTime.dateTimeValue() ?? DateTime.now(),
        this?.endDateTime.dateTimeValue() ?? DateTime.now(),
        this?.branches?.map((item) => item.toDomain()).toList() ?? [],
        this?.services?.map((item) => item.toDomain()).toList() ?? [],
      );
}

/* -------------------------------------------------------------------------- */
/*                                 Pagination                                 */
/* -------------------------------------------------------------------------- */
extension NunNullPagination<T> on PaginationResponse? {
  PaginationResult<T> toDomain(T Function(Map<String, dynamic>) itemMapper) =>
      PaginationResult<T>(
        this?.total ?? Constants.zero,
        this?.currentPage ?? Constants.zero,
        this?.totalPages ?? Constants.zero,
        this?.items?.map((item) => itemMapper(item)).toList() ?? [],
      );
}
/* -------------------------------------------------------------------------- */

/*                                 Pagination                                 */
/* -------------------------------------------------------------------------- */
extension NunNullExcel<T> on ExcelResponse? {
  ExcelReport toDomain() => ExcelReport(
        this?.fileUrl ?? Constants.empty,
      );
}

extension NunNullExcelHistory<T> on ExcelHistoryResponse? {
  ExcelHistory toDomain() => ExcelHistory(
        this?.id ?? Constants.empty,
        this?.type ?? Constants.empty,
        this?.link ?? Constants.empty,
        this?.createdAt ?? Constants.empty,
      );
}

/* -------------------------------------------------------------------------- */
/*                                 UnPagination                                 */
/* -------------------------------------------------------------------------- */
extension NunNullUnPagination<T> on PaginationResponse? {
  UnPaginationResult<T> toDomain(T Function(Map<String, dynamic>) itemMapper) =>
      UnPaginationResult<T>(
        this?.total ?? Constants.zero,
        this?.currentPage ?? Constants.zero,
        this?.totalPages ?? Constants.zero,
        this?.items?.map((item) => itemMapper(item)).toList() ?? [],
      );
}

/* -------------------------------------------------------------------------- */
/*                              Employee Position                             */
/* -------------------------------------------------------------------------- */
extension NunNullEmployeeType on EmployeeTypeResponse? {
  EmployeeType toDomain() => EmployeeType(
        this?.id ?? Constants.empty,
        this?.usersCount ?? Constants.zero,
        this?.typeEnglish ?? Constants.empty,
        this?.typeArabic ?? Constants.empty,
      );
}

/* -------------------------------------------------------------------------- */
/*                              Payment Position                              */
/* -------------------------------------------------------------------------- */
extension NunNullPaymentMethod on PaymentMethodResponse? {
  PaymentMethod toDomain() => PaymentMethod(
        this?.id ?? Constants.empty,
        this?.methodEnglish ?? Constants.empty,
        this?.methodArabic ?? Constants.empty,
        this?.image ?? Constants.empty,
      );
}

/* -------------------------------------------------------------------------- */
/*                                Employee Type                               */
/* -------------------------------------------------------------------------- */
extension NunNullEmployeePosition on EmployeePositionResponse? {
  EmployeePosition toDomain() => EmployeePosition(
        this?.id ?? Constants.empty,
        userRole,
        this?.positionInEnglish ?? Constants.empty,
        this?.positionInArabic ?? Constants.empty,
      );

  UserRole get userRole {
    final roleName = (this?.postion).orEmpty();
    for (var item in UserRole.values) {
      if (item.name == roleName) {
        return item;
      }
    }
    return UserRole.RECEPTIONIST;
  }
}

/* -------------------------------------------------------------------------- */
/*                                  Employee                                  */
/* -------------------------------------------------------------------------- */
extension NunNullEmployee on EmployeeResponse? {
  Employee toDomain() => Employee(
        this?.id ?? Constants.empty,
        (this?.arName ?? this?.username).orEmpty(),
        (this?.enName ?? this?.username).orEmpty(),
        this?.role ?? Constants.empty,
        this?.image ?? Constants.empty,
        this?.workingHours?.toString() ?? Constants.empty,
        this?.email ?? Constants.empty,
        this?.countryCode ?? Constants.empty,
        this?.phoneNumber ?? Constants.empty,
        (this?.status).orEmpty(),
        (this?.completedOrdersCount).orZero(),
        (this?.totalReviews).orZero(),
        (this?.newestAvgRating).orZero(),
        (this?.oldestAvgRating).orZero(),
        this?.branch?.toDomain(),
        this?.position?.toDomain(),
        this?.employeeType?.toDomain(),
      );
}

/* -------------------------------------------------------------------------- */
/*                                 Reservation                                */
/* -------------------------------------------------------------------------- */
extension NunNullReservation on ReservationResponse? {
  Reservation toDomain() => Reservation(
        (this?.id).orEmpty(),
        (this?.startTime).dateTimeValue(),
        (this?.endTime).dateTimeValue(),
        (double.tryParse(this?.totalPrice.toString() ?? "0.0")).orZero(),
        (double.tryParse(this?.deposit.toString() ?? "0.0")).orZero(),
        (this?.depositContent).orEmpty(),
        this?.customer?.toDomain(),
        this?.branch?.toDomain(),
        this?.services?.map((item) => item.toDomain()).toList() ?? [],
        this?.rootoshes?.map((item) => item.toDomain()).toList() ?? [],
      );
}

extension NunNullSearchFilter on SearchFilterResponse? {
  SearchFilter toDomain() => SearchFilter(
        this?.customers?.map((item) => item.toDomain()).toList() ?? [],
        this?.orders?.map((item) => item.toDomain()).toList() ?? [],
      );
}

/* -------------------------------------------------------------------------- */
/*                                   Rootosh                                  */
/* -------------------------------------------------------------------------- */

extension NunNullRootosh on RootoshResponse? {
  Rootosh toDomain() => Rootosh(
        (this?.id).orEmpty(),
        (this?.arabicName).orEmpty(),
        (this?.englishName).orEmpty(),
        (this?.description).orEmpty(),
        Duration(
            minutes: this?.durationMins ?? this?.duration ?? Constants.zero),
        this?.monthsToExpire ?? Constants.zero,
        (this?.expirationDate).dateTimeValue(),
        (this?.service).toDomain(),
      );
}

/* -------------------------------------------------------------------------- */
/*                              Time Slot Mapper                              */
/* -------------------------------------------------------------------------- */
extension NunNullTimeSlot on TimeSlotResponse? {
  TimeSlot toDomain() => TimeSlot(
        (this?.startTime).dateTimeValue(),
        (this?.endTime).dateTimeValue(),
        (this?.duration).orZero(),
      );
}

/* -------------------------------------------------------------------------- */
/*                           Active Time Slot Mapper                          */
/* -------------------------------------------------------------------------- */
extension NunNullActiveTimeSlot on ActiveTimeSlotResponse? {
  ActiveTimeSlot toDomain() => ActiveTimeSlot(
        (this?.id).orEmpty(),
        (this?.startTime).dateTimeValue(),
        (this?.endTime).dateTimeValue(),
        this?.order?.toDomain(),
        this?.customer?.toDomain(),
      );
}

/* -------------------------------------------------------------------------- */
/*                               Cutomer Mapper                               */
/* -------------------------------------------------------------------------- */
extension NunNullCustomer on CustomerResponse? {
  Customer toDomain() => Customer(
        (this?.id).orEmpty(),
        (this?.orderCount ?? this?.reservationCount).orZero(),
        (this?.countryCode).orEmpty(),
        (this?.phoneNumber).orEmpty(),
        (this?.fullName).orEmpty(),
        (this?.name).orEmpty(),
        (this?.dateOfBirth).dateTimeValue(),
        (this?.dateOfBirth).dateTimeValue(),
        this?.lastRootoshes?.map((item) => item.toDomain()).toList() ?? [],
      );
}

/* -------------------------------------------------------------------------- */
/*                                Order Receipt                               */
/* -------------------------------------------------------------------------- */
extension NunNullOrderReceipt on OrderReceiptResponse? {
  OrderReceipt toDomain() => OrderReceipt(
        (this?.id).orEmpty(),
        (this?.message).orEmpty(),
        (this?.reservationTimeSlot).orEmpty(),
        (double.tryParse((this?.totalPayment).toString())).orZero(),
        (double.tryParse((this?.discount).toString())).orZero(),
        (double.tryParse((this?.remaining).toString())).orZero(),
        (this?.generatedAt).dateTimeValue(),
        (this?.order).toDomain(),
        // getPeriod((this?.reservationTimeSlot).orEmpty()),
        this?.paymentForServices?.map((item) => item.toDomain()).toList() ?? [],
      );

  // TimeOfDay getPeriod(String value) {
  //   if (value.isEmpty) return TimeOfDay(hour: 0, minute: 0);
  //   final parts = value.split(":");
  //   if (parts.isNotEmpty) {
  //     int hour = int.parse(parts[0]);
  //     int minute = int.parse(parts[1]);
  //     return TimeOfDay(hour: hour, minute: minute);
  //   }
  //   return const TimeOfDay(hour: 0, minute: 0);
  // }
}

/* -------------------------------------------------------------------------- */
/*                                Order Comment                               */
/* -------------------------------------------------------------------------- */
extension NunNullOrderComment on OrderCommentResponse? {
  OrderComment toDomain() => OrderComment(
        (this?.id).orEmpty(),
        (this?.content).orEmpty(),
        (this?.imageBeforeUrl).orEmpty(),
        (this?.imageAfterUrl).orEmpty(),
        (this?.createdAt).dateTimeValue(),
        (this?.employee).toDomain(),
        this?.reviews?.map((item) => item.toDomain()).toList() ?? [],
      );
}

/* -------------------------------------------------------------------------- */
/*                                Order Comment                               */
/* -------------------------------------------------------------------------- */
extension NunNullServicesReport on ServicesReportResponse? {
  ServicesReport toDomain() => ServicesReport(
        (this?.id).orEmpty(),
        (this?.arabic_Name).orEmpty(),
        (this?.duration_Mins).orZero(),
        (this?.imageUrl).orEmpty(),
        (this?.english_Name).orEmpty(),
        (this?.months_To_Expire).orZero(),
        (this?.price).orEmpty(),
        (this?.reservationCount).orZero(),
        (this?.rootosh_Number).orZero(),
      );
}

/* -------------------------------------------------------------------------- */
/*                                Order Comment                               */
/* -------------------------------------------------------------------------- */
extension NunNullOrderPaymentGetawayReport on PaymentGetawayReportResponse? {
  PaymentGetawayReport toDomain() => PaymentGetawayReport(
        (this?.paymentId).orEmpty(),
        (this?.methodName).orEmpty(),
        (this?.methodImage).orEmpty(),
        (this?.numberOfTransactions).orEmpty(),
        (this?.totalIncome).orZero(),
        (this?.totalRefund).orZero(),
      );
}

/* -------------------------------------------------------------------------- */
/*                                Order Mapper                                */
/* -------------------------------------------------------------------------- */
extension NunNullOrder on OrderResponse? {
  ReservationOrder toDomain() => ReservationOrder(
        (this?.id).orEmpty(),
        (this?.date).dateTimeValue(),
        (this?.serviceEnglish).orEmpty(),
        (this?.serviceArabic).orEmpty(),
        (this?.orderInvoice?.toString()).orEmpty(),
        this?.offerId,
        this?.sharableOfferId,
        this?.couponId,
        this?.refundReason,
        this?.refundReceipt,
        this?.confirmPayemntReceipt,
        (this?.isReviewed).orFalse(),
        this?.startWorkingAt == null
            ? null
            : (this?.startWorkingAt).dateTimeValue(),
        this?.assignedAt == null ? null : (this?.assignedAt).dateTimeValue(),
        _orderStatus((this?.status).orEmpty()),
        _paymentStatus((this?.paymentStatus).orEmpty()),
        this?.reservation.toDomain(),
        this?.artist.toDomain(),
        this?.customer.toDomain(),
        this?.branch.toDomain(),
        this?.createdBy.toDomain(),
        this?.confirmedBy.toDomain(),
        this?.payment.toDomain(),
      );

  OrderStatus? _orderStatus(String value) {
    if (OrderStatus.Pending.serverName == value) return OrderStatus.Pending;
    if (OrderStatus.InQueue.serverName == value) return OrderStatus.InQueue;
    if (OrderStatus.Working.serverName == value) return OrderStatus.Working;
    if (OrderStatus.Reviewed.serverName == value) return OrderStatus.Reviewed;
    if (OrderStatus.Completed.serverName == value) return OrderStatus.Completed;
    if (OrderStatus.Canceled.serverName == value) return OrderStatus.Canceled;
    if (OrderStatus.Abscent.serverName == value) return OrderStatus.Abscent;
    if (OrderStatus.Refuneded.serverName == value) return OrderStatus.Refuneded;
    return null;
  }

  OrderPaymentStatus? _paymentStatus(String value) {
    if (OrderPaymentStatus.Paid.serverName == value) {
      return OrderPaymentStatus.Paid;
    }
    if (OrderPaymentStatus.PartiallyPaid.serverName == value) {
      return OrderPaymentStatus.PartiallyPaid;
    }
    return null;
  }
}

/* -------------------------------------------------------------------------- */
/*                               Report Comment                               */
/* -------------------------------------------------------------------------- */
extension NunNullReport on ReportResponse? {
  Report toDomain() => Report(
        (this?.pending).orZero(),
        (this?.reviewed).orZero(),
        (this?.inQueue).orZero(),
        (this?.working).orZero(),
        (this?.completed).orZero(),
        (this?.canceled).orZero(),
      );
}

/* -------------------------------------------------------------------------- */
/*                                Home Analysis                               */
/* -------------------------------------------------------------------------- */
extension NunNullHomeAnalysis on HomeAnalysisResponse? {
  HomeAnalysis toDomain() => HomeAnalysis(
        (this?.branchCount).orZero(),
        (this?.employeeCount).orZero(),
        (this?.customerCount).orZero(),
        (this?.serviceCount).orZero(),
        (this?.activeOffersCount).orZero(),
        (this?.activeSharableOffersCount).orZero(),
      );
}

/* -------------------------------------------------------------------------- */
/*                                Home Analysis                               */
/* -------------------------------------------------------------------------- */
extension NunNullAdminReport on AdminReportResponse? {
  AdminReport toDomain() => AdminReport(
        (this?.userId).orEmpty(),
        (this?.userName).orEmpty(),
        (this?.userEmail).orEmpty(),
        (this?.orderCount).orZero(),
        (this?.totalIncome).orZero(),
        (this?.totalRefund).orZero(),
      );
}

/* -------------------------------------------------------------------------- */
/*                           Top Reservation Mapper                           */
/* -------------------------------------------------------------------------- */
extension NunNullTopReservation on TopReservationResponse? {
  TopReservation toDomain() => TopReservation(
        (this?.id).orEmpty(),
        (this?.orderId).orEmpty(),
        (this?.startTime).dateTimeValue(),
        (this?.endTime).dateTimeValue(),
        (this?.createdAt).dateTimeValue(),
        (this?.totalPrice).orEmpty(),
        (this?.deposit).orEmpty(),
        (this?.depositUrl).orEmpty(),
        this?.customer.toDomain(),
      );
}

/* -------------------------------------------------------------------------- */
/*                               Services Report                              */
/* -------------------------------------------------------------------------- */

extension NunNullSystemServicesReport on SystemServicesReportResponse? {
  SystemServicesReport toDomain() => SystemServicesReport(
        (this?.totalRevenue).toString(),
        this?.services?.map((item) => item.toDomain()).toList() ?? [],
      );
}

extension NunNullServiceReport on ServiceReportResponse? {
  ServiceReport toDomain() => ServiceReport(
        (this?.serviceId).orEmpty(),
        (this?.arName).orEmpty(),
        (this?.enName).orEmpty(),
        (this?.servicePrice).orEmpty(),
        (this?.usagecount).orEmpty(),
        (this?.customercount).orEmpty(),
        (this?.totalrevenue).orEmpty(),
      );
}

/* -------------------------------------------------------------------------- */
/*                            Branch Report Mapper                            */
/* -------------------------------------------------------------------------- */

extension NunNullBranchReport on BranchReportResponse? {
  BranchReport toDomain() => BranchReport(
        (this?.branchId).orEmpty(),
        (this?.branchName).orEmpty(),
        (this?.location).orEmpty(),
        (this?.totalDeposits).orZero(),
        (this?.totalRemaining).orZero(),
      );
}

/* -------------------------------------------------------------------------- */
/*                             Offer Report Mapper                            */
/* -------------------------------------------------------------------------- */
extension NunNullOfferReport on OfferReportResponse? {
  OfferReport toDomain() => OfferReport(
        (this?.offerId).orEmpty(),
        (this?.name).orEmpty(),
        (this?.startDateTime).orEmpty(),
        (this?.enddateTime).orEmpty(),
        (this?.discount).orEmpty(),
        (this?.totalRevenue).orEmpty(),
        (this?.usageCount).orZero(),
      );
}

extension NunNullSharableOfferReport on SharableOfferReportResponse? {
  SharableOfferReport toDomain() => SharableOfferReport(
        (this?.offerId).orEmpty(),
        (this?.name).orEmpty(),
        (this?.startDateTime).orEmpty(),
        (this?.enddateTime).orEmpty(),
        (this?.discount).orEmpty(),
        (this?.totalRevenue).orEmpty(),
        (this?.usageCount).orZero(),
      );
}

/* -------------------------------------------------------------------------- */
/*                               Order Financial                              */
/* -------------------------------------------------------------------------- */

extension NunNullFinancialOrders on FinancialOrdersResponse? {
  FinancialOrders toDomain() => FinancialOrders(
        (this?.totalRevenue).orEmpty(),
        (this?.orderStatusCounts).toDomain(),
        this?.orderReports?.map((item) => item.toDomain()).toList() ?? [],
      );
}

extension NunNullOrderFinancial on OrderFinancialResponse? {
  OrderFinancial toDomain() => OrderFinancial(
        (this?.orderId).orEmpty(),
        (this?.paymentStatus).orEmpty(),
        (this?.status).orEmpty(),
        (this?.refundAmount).orZero(),
        (this?.revenue).orZero(),
      );
}

/* -------------------------------------------------------------------------- */
/*                                 User Mapper                                */
/* -------------------------------------------------------------------------- */
extension NunNullUser on UserResponse? {
  User toDomain() => User(
        (this?.id).orEmpty(),
        (this?.username).orEmpty(),
        (this?.email).orEmpty(),
        (this?.image).orEmpty(),
        userRole,
      );

  UserRole get userRole {
    final roleName = (this?.role).orEmpty();
    for (var item in UserRole.values) {
      if (item.name == roleName) {
        return item;
      }
    }
    return UserRole.RECEPTIONIST;
  }
}

/* -------------------------------------------------------------------------- */
/*                           Employee Orders Report                           */
/* -------------------------------------------------------------------------- */
extension NunNullEmployeeOrders on EmployeeOrdersResponse? {
  EmployeeOrdersReport toDomain() => EmployeeOrdersReport(
        (this?.userId).orEmpty(),
        (this?.username).orEmpty(),
        (this?.email).orEmpty(),
        (this?.role).orEmpty(),
        (this?.orderCount).orEmpty(),
        (this?.branchName).orEmpty(),
        (this?.branchId).orEmpty(),
      );

  UserRole get userRole {
    final roleName = (this?.role).orEmpty();
    for (var item in UserRole.values) {
      if (item.name == roleName) {
        return item;
      }
    }
    return UserRole.RECEPTIONIST;
  }
}

extension NunNullReview on ReviewResponse? {
  Review toDomain() => Review(
        (this?.id).orEmpty(),
        (this?.rating).orZero(),
        (this?.imageOrder).orEmpty(),
        (this?.commentBefore).orEmpty(),
        (this?.commenAfter).orEmpty(),
        (this?.reviewer).toDomain(),
        (this?.artist).toDomain(),
      );
}

/* -------------------------------------------------------------------------- */
/*                             Gift Coupon Mapper                             */
/* -------------------------------------------------------------------------- */

extension NunNullGiftCoupon on GiftCouponResponse? {
  GiftCoupon toDomain() => GiftCoupon(
        (this?.id).orEmpty(),
        (this?.couponCode).orEmpty(),
        (this?.createdAt).orEmpty(),
        (this?.startDateTime).orEmpty(),
        (this?.endDateTime).orEmpty(),
        (this?.isRedeemed).orFalse(),
        (this?.totalServicesCount).orZero(),
        (this?.remainingServicesCount).orZero(),
        (this?.usedServicesCount).orZero(),
        (this?.giftedServices).orZero(),
        (this?.sharableOffer).toDomain(),
        (this?.ownedBy).toDomain(),
        this?.services?.map((item) => item.toDomain()).toList() ?? [],
        this?.leftServices?.map((item) => item.toDomain()).toList() ?? [],
        this?.usedServices?.map((item) => item.toDomain()).toList() ?? [],
      );
}

/* -------------------------------------------------------------------------- */
/*                             Order Action Mapper                            */
/* -------------------------------------------------------------------------- */
extension NunNullOrderAction on OrderActionResponse? {
  OrderAction toDomain() => OrderAction(
        (this?.id).orEmpty(),
        (this?.actionAr).orEmpty(),
        (this?.actionEn).orEmpty(),
        (this?.createdAt).dateTimeValue(),
        this?.branch?.toDomain(),
        this?.createdBy?.toDomain(),
      );
}

// API -> data Source dn -> Repo -> Usecase
