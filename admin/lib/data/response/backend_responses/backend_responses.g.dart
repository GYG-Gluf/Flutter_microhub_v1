// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'backend_responses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthenticationResponse _$AuthenticationResponseFromJson(
        Map<String, dynamic> json) =>
    AuthenticationResponse(
      json['accessToken'] as String?,
      json['refreshToken'] as String?,
      json['userName'] as String?,
    );

Map<String, dynamic> _$AuthenticationResponseToJson(
        AuthenticationResponse instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'userName': instance.userName,
    };

PaginationResponse _$PaginationResponseFromJson(Map<String, dynamic> json) =>
    PaginationResponse(
      (json['total'] as num?)?.toInt(),
      (json['currentPage'] as num?)?.toInt(),
      (json['totalPages'] as num?)?.toInt(),
      json['items'] as List<dynamic>?,
    );

Map<String, dynamic> _$PaginationResponseToJson(PaginationResponse instance) =>
    <String, dynamic>{
      'total': instance.total,
      'currentPage': instance.currentPage,
      'totalPages': instance.totalPages,
      'items': instance.items,
    };

ExcelResponse _$ExcelResponseFromJson(Map<String, dynamic> json) =>
    ExcelResponse(
      json['url'] as String?,
    );

Map<String, dynamic> _$ExcelResponseToJson(ExcelResponse instance) =>
    <String, dynamic>{
      'url': instance.url,
    };

ExcelHistoryResponse _$ExcelHistoryResponseFromJson(
        Map<String, dynamic> json) =>
    ExcelHistoryResponse(
      json['id'] as String?,
      json['type'] as String?,
      json['link'] as String?,
      json['createdAt'] as String?,
    );

Map<String, dynamic> _$ExcelHistoryResponseToJson(
        ExcelHistoryResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'link': instance.link,
      'createdAt': instance.createdAt,
    };

BranchResponse _$BranchResponseFromJson(Map<String, dynamic> json) =>
    BranchResponse(
      json['id'] as String?,
      json['name'] as String?,
      json['location'] as String?,
      json['image'] as String?,
    );

Map<String, dynamic> _$BranchResponseToJson(BranchResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'location': instance.location,
      'image': instance.image,
    };

BranchCalendarResponse _$BranchCalendarResponseFromJson(
        Map<String, dynamic> json) =>
    BranchCalendarResponse(
      json['branch'] == null
          ? null
          : BranchResponse.fromJson(json['branch'] as Map<String, dynamic>),
      (json['workingHours'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      (json['reservations'] as List<dynamic>?)
          ?.map((e) => ReservationResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$BranchCalendarResponseToJson(
        BranchCalendarResponse instance) =>
    <String, dynamic>{
      'branch': instance.branch,
      'workingHours': instance.workingHours,
      'reservations': instance.reservations,
    };

BranchWorkingDayResponse _$BranchWorkingDayResponseFromJson(
        Map<String, dynamic> json) =>
    BranchWorkingDayResponse(
      json['id'] as String?,
      json['dayOfWeek'] as String?,
      (json['workingHours'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      json['branch'] == null
          ? null
          : BranchResponse.fromJson(json['branch'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$BranchWorkingDayResponseToJson(
        BranchWorkingDayResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'dayOfWeek': instance.dayOfWeek,
      'workingHours': instance.workingHours,
      'branch': instance.branch,
    };

PaymentMethodResponse _$PaymentMethodResponseFromJson(
        Map<String, dynamic> json) =>
    PaymentMethodResponse(
      json['id'] as String?,
      json['methodEnglish'] as String?,
      json['methodArabic'] as String?,
      json['image'] as String?,
    );

Map<String, dynamic> _$PaymentMethodResponseToJson(
        PaymentMethodResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'methodEnglish': instance.methodEnglish,
      'methodArabic': instance.methodArabic,
      'image': instance.image,
    };

ServiceResponse _$ServiceResponseFromJson(Map<String, dynamic> json) =>
    ServiceResponse(
      json['id'] as String?,
      json['name'] as String?,
      json['arabic_Name'] as String?,
      json['english_Name'] as String?,
      (json['duration_Mins'] as num?)?.toInt(),
      (json['duration'] as num?)?.toInt(),
      (json['rootosh_Number'] as num?)?.toInt(),
      (json['months_To_Expire'] as num?)?.toInt(),
      json['price'],
      json['imageUrl'] as String?,
    );

Map<String, dynamic> _$ServiceResponseToJson(ServiceResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'arabic_Name': instance.arabicName,
      'english_Name': instance.englishName,
      'name': instance.name,
      'duration_Mins': instance.durationMins,
      'duration': instance.duration,
      'rootosh_Number': instance.rootoshNumber,
      'months_To_Expire': instance.monthsToExpire,
      'price': instance.price,
      'imageUrl': instance.imageUrl,
    };

RootoshResponse _$RootoshResponseFromJson(Map<String, dynamic> json) =>
    RootoshResponse(
      json['id'] as String?,
      json['arabic_Name'] as String?,
      json['english_Name'] as String?,
      json['description'] as String?,
      json['duration_Mins'],
      json['duration'],
      json['expireduration'],
      json['expirationDate'] as String?,
      json['service'] == null
          ? null
          : ServiceResponse.fromJson(json['service'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RootoshResponseToJson(RootoshResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'arabic_Name': instance.arabicName,
      'english_Name': instance.englishName,
      'description': instance.description,
      'duration_Mins': instance.durationMins,
      'duration': instance.duration,
      'expireduration': instance.monthsToExpire,
      'expirationDate': instance.expirationDate,
      'service': instance.service,
    };

EmployeePositionResponse _$EmployeePositionResponseFromJson(
        Map<String, dynamic> json) =>
    EmployeePositionResponse(
      json['id'] as String?,
      json['postion'] as String?,
      json['positionInEnglish'] as String?,
      json['positionInArabic'] as String?,
    );

Map<String, dynamic> _$EmployeePositionResponseToJson(
        EmployeePositionResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'postion': instance.postion,
      'positionInEnglish': instance.positionInEnglish,
      'positionInArabic': instance.positionInArabic,
    };

EmployeeTypeResponse _$EmployeeTypeResponseFromJson(
        Map<String, dynamic> json) =>
    EmployeeTypeResponse(
      json['id'] as String?,
      (json['usersCount'] as num?)?.toInt(),
      json['typeEnglish'] as String?,
      json['typeArabic'] as String?,
    );

Map<String, dynamic> _$EmployeeTypeResponseToJson(
        EmployeeTypeResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'usersCount': instance.usersCount,
      'typeEnglish': instance.typeEnglish,
      'typeArabic': instance.typeArabic,
    };

EmployeeResponse _$EmployeeResponseFromJson(Map<String, dynamic> json) =>
    EmployeeResponse(
      json['id'] as String?,
      json['username'] as String?,
      json['english_Name'] as String?,
      json['arabic_Name'] as String?,
      json['role'] as String?,
      json['image'] as String?,
      json['workingHours'],
      json['email'] as String?,
      json['countryCode'] as String?,
      json['phoneNumber'] as String?,
      json['status'] as String?,
      (json['completedOrdersCount'] as num?)?.toInt(),
      (json['totalReviews'] as num?)?.toDouble(),
      (json['newestAvgRating'] as num?)?.toDouble(),
      (json['oldestAvgRating'] as num?)?.toDouble(),
      json['branch'] == null
          ? null
          : BranchResponse.fromJson(json['branch'] as Map<String, dynamic>),
      json['position'] == null
          ? null
          : EmployeePositionResponse.fromJson(
              json['position'] as Map<String, dynamic>),
      json['employeeType'] == null
          ? null
          : EmployeeTypeResponse.fromJson(
              json['employeeType'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EmployeeResponseToJson(EmployeeResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'english_Name': instance.arName,
      'arabic_Name': instance.enName,
      'role': instance.role,
      'image': instance.image,
      'workingHours': instance.workingHours,
      'email': instance.email,
      'countryCode': instance.countryCode,
      'phoneNumber': instance.phoneNumber,
      'status': instance.status,
      'completedOrdersCount': instance.completedOrdersCount,
      'totalReviews': instance.totalReviews,
      'newestAvgRating': instance.newestAvgRating,
      'oldestAvgRating': instance.oldestAvgRating,
      'branch': instance.branch,
      'position': instance.position,
      'employeeType': instance.employeeType,
    };

OfferResponse _$OfferResponseFromJson(Map<String, dynamic> json) =>
    OfferResponse(
      json['id'] as String?,
      json['offerName'] as String?,
      json['startDateTime'] as String?,
      json['endDateTime'] as String?,
      json['discountPercentage'],
      json['isActive'] as bool?,
      (json['services'] as List<dynamic>?)
          ?.map((e) => ServiceResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['branches'] as List<dynamic>?)
          ?.map((e) => BranchResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OfferResponseToJson(OfferResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'offerName': instance.offerName,
      'startDateTime': instance.startDateTime,
      'endDateTime': instance.endDateTime,
      'discountPercentage': instance.discountPercentage,
      'isActive': instance.isActive,
      'services': instance.services,
      'branches': instance.branches,
    };

ReservationResponse _$ReservationResponseFromJson(Map<String, dynamic> json) =>
    ReservationResponse(
      json['id'] as String?,
      json['start_Time'] as String?,
      json['end_Time'] as String?,
      json['totalPrice'],
      json['deposit'],
      json['deposit_Content'] as String?,
      json['branch'] == null
          ? null
          : BranchResponse.fromJson(json['branch'] as Map<String, dynamic>),
      json['customer'] == null
          ? null
          : CustomerResponse.fromJson(json['customer'] as Map<String, dynamic>),
      (json['services'] as List<dynamic>?)
          ?.map((e) => ServiceResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['rootoshes'] as List<dynamic>?)
          ?.map((e) => RootoshResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ReservationResponseToJson(
        ReservationResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'start_Time': instance.startTime,
      'end_Time': instance.endTime,
      'deposit_Content': instance.depositContent,
      'totalPrice': instance.totalPrice,
      'deposit': instance.deposit,
      'branch': instance.branch,
      'customer': instance.customer,
      'services': instance.services,
      'rootoshes': instance.rootoshes,
    };

CreatedReservationResponse _$CreatedReservationResponseFromJson(
        Map<String, dynamic> json) =>
    CreatedReservationResponse(
      json['reservation'] == null
          ? null
          : ReservationResponse.fromJson(
              json['reservation'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CreatedReservationResponseToJson(
        CreatedReservationResponse instance) =>
    <String, dynamic>{
      'reservation': instance.reservation,
    };

ForgetPasswordResponse _$ForgetPasswordResponseFromJson(
        Map<String, dynamic> json) =>
    ForgetPasswordResponse(
      json['message'] as String?,
      json['resetToken'] as String?,
    );

Map<String, dynamic> _$ForgetPasswordResponseToJson(
        ForgetPasswordResponse instance) =>
    <String, dynamic>{
      'message': instance.message,
      'resetToken': instance.resetToken,
    };

TimeSlotResponse _$TimeSlotResponseFromJson(Map<String, dynamic> json) =>
    TimeSlotResponse(
      json['startTime'] as String?,
      json['endTime'] as String?,
      (json['day'] as num?)?.toInt(),
      (json['month'] as num?)?.toInt(),
      (json['year'] as num?)?.toInt(),
      (json['duration'] as num?)?.toInt(),
    );

Map<String, dynamic> _$TimeSlotResponseToJson(TimeSlotResponse instance) =>
    <String, dynamic>{
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'day': instance.day,
      'month': instance.month,
      'year': instance.year,
      'duration': instance.duration,
    };

ActiveTimeSlotResponse _$ActiveTimeSlotResponseFromJson(
        Map<String, dynamic> json) =>
    ActiveTimeSlotResponse(
      json['id'] as String?,
      json['start_Time'] as String?,
      json['end_Time'] as String?,
      json['order'] == null
          ? null
          : OrderResponse.fromJson(json['order'] as Map<String, dynamic>),
      json['customer'] == null
          ? null
          : CustomerResponse.fromJson(json['customer'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ActiveTimeSlotResponseToJson(
        ActiveTimeSlotResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'start_Time': instance.startTime,
      'end_Time': instance.endTime,
      'order': instance.order,
      'customer': instance.customer,
    };

CustomerResponse _$CustomerResponseFromJson(Map<String, dynamic> json) =>
    CustomerResponse(
      json['id'] as String?,
      (json['orderCount'] as num?)?.toInt(),
      (json['reservationCount'] as num?)?.toInt(),
      json['country_Code'] as String?,
      json['phoneNumber'] as String?,
      json['fullName'] as String?,
      json['name'] as String?,
      json['dateOfBirth'] as String?,
      json['rootoshesexpirationDate'] as String?,
      (json['lastRootoshes'] as List<dynamic>?)
          ?.map((e) => RootoshResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CustomerResponseToJson(CustomerResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderCount': instance.orderCount,
      'reservationCount': instance.reservationCount,
      'country_Code': instance.countryCode,
      'phoneNumber': instance.phoneNumber,
      'fullName': instance.fullName,
      'name': instance.name,
      'dateOfBirth': instance.dateOfBirth,
      'rootoshesexpirationDate': instance.rootoshesexpirationDate,
      'lastRootoshes': instance.lastRootoshes,
    };

OrderResponse _$OrderResponseFromJson(Map<String, dynamic> json) =>
    OrderResponse(
      json['id'] as String?,
      json['date'] as String?,
      json['serviceEnglish'] as String?,
      json['serviceArabic'] as String?,
      json['orderInvoice'],
      json['offerId'] as String?,
      json['sharableOfferId'] as String?,
      json['couponId'] as String?,
      json['image_order_refund_reason'] as String?,
      json['image_order_refund'] as String?,
      json['image_order_payment_status_Url'] as String?,
      json['isReviewed'] as bool?,
      json['status'] as String?,
      json['paymentStatus'] as String?,
      json['assignedAt'] as String?,
      json['startWorkingAt'] as String?,
      json['payment'] == null
          ? null
          : PaymentMethodResponse.fromJson(
              json['payment'] as Map<String, dynamic>),
      json['reservation'] == null
          ? null
          : ReservationResponse.fromJson(
              json['reservation'] as Map<String, dynamic>),
      json['customer'] == null
          ? null
          : CustomerResponse.fromJson(json['customer'] as Map<String, dynamic>),
      json['branch'] == null
          ? null
          : BranchResponse.fromJson(json['branch'] as Map<String, dynamic>),
      json['artist'] == null
          ? null
          : EmployeeResponse.fromJson(json['artist'] as Map<String, dynamic>),
      json['confirmedBy'] == null
          ? null
          : EmployeeResponse.fromJson(
              json['confirmedBy'] as Map<String, dynamic>),
      json['createdBy'] == null
          ? null
          : UserResponse.fromJson(json['createdBy'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderResponseToJson(OrderResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'date': instance.date,
      'serviceEnglish': instance.serviceEnglish,
      'serviceArabic': instance.serviceArabic,
      'orderInvoice': instance.orderInvoice,
      'isReviewed': instance.isReviewed,
      'status': instance.status,
      'offerId': instance.offerId,
      'sharableOfferId': instance.sharableOfferId,
      'couponId': instance.couponId,
      'image_order_refund_reason': instance.refundReason,
      'image_order_refund': instance.refundReceipt,
      'image_order_payment_status_Url': instance.confirmPayemntReceipt,
      'paymentStatus': instance.paymentStatus,
      'assignedAt': instance.assignedAt,
      'startWorkingAt': instance.startWorkingAt,
      'payment': instance.payment,
      'reservation': instance.reservation,
      'customer': instance.customer,
      'branch': instance.branch,
      'artist': instance.artist,
      'confirmedBy': instance.confirmedBy,
      'createdBy': instance.createdBy,
    };

ServicesReportResponse _$ServicesReportResponseFromJson(
        Map<String, dynamic> json) =>
    ServicesReportResponse(
      json['arabic_Name'] as String?,
      (json['duration_Mins'] as num?)?.toInt(),
      json['imageUrl'] as String?,
      json['english_Name'] as String?,
      json['id'] as String?,
      (json['months_To_Expire'] as num?)?.toInt(),
      json['price'] as String?,
      (json['reservationCount'] as num?)?.toInt(),
      (json['rootosh_Number'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ServicesReportResponseToJson(
        ServicesReportResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'imageUrl': instance.imageUrl,
      'arabic_Name': instance.arabic_Name,
      'english_Name': instance.english_Name,
      'price': instance.price,
      'duration_Mins': instance.duration_Mins,
      'rootosh_Number': instance.rootosh_Number,
      'months_To_Expire': instance.months_To_Expire,
      'reservationCount': instance.reservationCount,
    };

PaymentGetawayReportResponse _$PaymentGetawayReportResponseFromJson(
        Map<String, dynamic> json) =>
    PaymentGetawayReportResponse(
      json['paymentId'] as String?,
      json['methodName'] as String?,
      json['methodImage'] as String?,
      json['numberOfTransactions'] as String?,
      (json['totalIncome'] as num?)?.toDouble(),
      (json['totalRefund'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$PaymentGetawayReportResponseToJson(
        PaymentGetawayReportResponse instance) =>
    <String, dynamic>{
      'paymentId': instance.paymentId,
      'methodName': instance.methodName,
      'methodImage': instance.methodImage,
      'numberOfTransactions': instance.numberOfTransactions,
      'totalIncome': instance.totalIncome,
      'totalRefund': instance.totalRefund,
    };

OrderReceiptResponse _$OrderReceiptResponseFromJson(
        Map<String, dynamic> json) =>
    OrderReceiptResponse(
      json['id'] as String?,
      json['message'] as String?,
      json['generatedAt'] as String?,
      json['reservationTimeSlot'] as String?,
      json['totalPayment'],
      json['discount'],
      json['remaining'],
      json['order'] == null
          ? null
          : OrderResponse.fromJson(json['order'] as Map<String, dynamic>),
      (json['paymentForServices'] as List<dynamic>?)
          ?.map((e) => ServiceResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrderReceiptResponseToJson(
        OrderReceiptResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'message': instance.message,
      'generatedAt': instance.generatedAt,
      'reservationTimeSlot': instance.reservationTimeSlot,
      'discount': instance.discount,
      'totalPayment': instance.totalPayment,
      'remaining': instance.remaining,
      'order': instance.order,
      'paymentForServices': instance.paymentForServices,
    };

CreatedReceiptResponse _$CreatedReceiptResponseFromJson(
        Map<String, dynamic> json) =>
    CreatedReceiptResponse(
      json['receipt'] == null
          ? null
          : OrderReceiptResponse.fromJson(
              json['receipt'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CreatedReceiptResponseToJson(
        CreatedReceiptResponse instance) =>
    <String, dynamic>{
      'receipt': instance.receipt,
    };

OrderCommentResponse _$OrderCommentResponseFromJson(
        Map<String, dynamic> json) =>
    OrderCommentResponse(
      json['id'] as String?,
      json['content'] as String?,
      json['imageBeforeUrl'] as String?,
      json['imageAfterUrl'] as String?,
      json['createdAt'] as String?,
      json['employee'] == null
          ? null
          : EmployeeResponse.fromJson(json['employee'] as Map<String, dynamic>),
      (json['reviews'] as List<dynamic>?)
          ?.map((e) => ReviewResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrderCommentResponseToJson(
        OrderCommentResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content': instance.content,
      'imageBeforeUrl': instance.imageBeforeUrl,
      'imageAfterUrl': instance.imageAfterUrl,
      'createdAt': instance.createdAt,
      'employee': instance.employee,
      'reviews': instance.reviews,
    };

ReportResponse _$ReportResponseFromJson(Map<String, dynamic> json) =>
    ReportResponse(
      (json['Pending'] as num?)?.toInt(),
      (json['Reviewed'] as num?)?.toInt(),
      (json['InQueue'] as num?)?.toInt(),
      (json['Working'] as num?)?.toInt(),
      (json['Completed'] as num?)?.toInt(),
      (json['Canceled'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ReportResponseToJson(ReportResponse instance) =>
    <String, dynamic>{
      'Pending': instance.pending,
      'Reviewed': instance.reviewed,
      'InQueue': instance.inQueue,
      'Working': instance.working,
      'Completed': instance.completed,
      'Canceled': instance.canceled,
    };

TopReservationResponse _$TopReservationResponseFromJson(
        Map<String, dynamic> json) =>
    TopReservationResponse(
      json['id'] as String?,
      json['orderId'] as String?,
      json['startTime'] as String?,
      json['endTime'] as String?,
      json['createdAt'] as String?,
      json['totalPrice'] as String?,
      json['deposit'] as String?,
      json['depositUrl'] as String?,
      json['customer'] == null
          ? null
          : CustomerResponse.fromJson(json['customer'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TopReservationResponseToJson(
        TopReservationResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderId': instance.orderId,
      'startTime': instance.startTime,
      'endTime': instance.endTime,
      'createdAt': instance.createdAt,
      'totalPrice': instance.totalPrice,
      'deposit': instance.deposit,
      'depositUrl': instance.depositUrl,
      'customer': instance.customer,
    };

HomeAnalysisResponse _$HomeAnalysisResponseFromJson(
        Map<String, dynamic> json) =>
    HomeAnalysisResponse(
      (json['branchCount'] as num?)?.toInt(),
      (json['employeeCount'] as num?)?.toInt(),
      (json['customerCount'] as num?)?.toInt(),
      (json['serviceCount'] as num?)?.toInt(),
      (json['activeOffersCount'] as num?)?.toInt(),
      (json['activeSharableOffersCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$HomeAnalysisResponseToJson(
        HomeAnalysisResponse instance) =>
    <String, dynamic>{
      'branchCount': instance.branchCount,
      'employeeCount': instance.employeeCount,
      'customerCount': instance.customerCount,
      'serviceCount': instance.serviceCount,
      'activeOffersCount': instance.activeOffersCount,
      'activeSharableOffersCount': instance.activeSharableOffersCount,
    };

AdminReportResponse _$AdminReportResponseFromJson(Map<String, dynamic> json) =>
    AdminReportResponse(
      json['userId'] as String?,
      json['userName'] as String?,
      json['userEmail'] as String?,
      (json['orderPending']+ json['orderCancelled']+ json['orderCompleted']as num?)?.toInt(),
      (json['totalIncome'] as num?)?.toInt(),
      (json['totalRefund'] as num?)?.toInt(),
    );

Map<String, dynamic> _$AdminReportResponseToJson(
        AdminReportResponse instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'userName': instance.userName,
      'userEmail': instance.userEmail,
      'orderCount': instance.orderCount,
      'totalIncome': instance.totalIncome,
      'totalRefund': instance.totalRefund,
    };

SystemServicesReportResponse _$SystemServicesReportResponseFromJson(
        Map<String, dynamic> json) =>
    SystemServicesReportResponse(
      json['totalRevenueForAllServices'],
      (json['services'] as List<dynamic>?)
          ?.map(
              (e) => ServiceReportResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SystemServicesReportResponseToJson(
        SystemServicesReportResponse instance) =>
    <String, dynamic>{
      'totalRevenueForAllServices': instance.totalRevenue,
      'services': instance.services,
    };

ServiceReportResponse _$ServiceReportResponseFromJson(
        Map<String, dynamic> json) =>
    ServiceReportResponse(
      json['service_id'] as String?,
      json['service_arabic_name'] as String?,
      json['service_english_name'] as String?,
      json['service_price'] as String?,
      json['usagecount'] as String?,
      json['customercount'] as String?,
      json['totalrevenue'] as String?,
    );

Map<String, dynamic> _$ServiceReportResponseToJson(
        ServiceReportResponse instance) =>
    <String, dynamic>{
      'service_id': instance.serviceId,
      'service_arabic_name': instance.arName,
      'service_english_name': instance.enName,
      'service_price': instance.servicePrice,
      'usagecount': instance.usagecount,
      'customercount': instance.customercount,
      'totalrevenue': instance.totalrevenue,
    };

BranchReportResponse _$BranchReportResponseFromJson(
        Map<String, dynamic> json) =>
    BranchReportResponse(
      json['branchId'] as String?,
      json['branchName'] as String?,
      json['location'] as String?,
      (json['totalDeposits'] as num?)?.toDouble(),
      (json['totalRemaining'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$BranchReportResponseToJson(
        BranchReportResponse instance) =>
    <String, dynamic>{
      'branchId': instance.branchId,
      'branchName': instance.branchName,
      'location': instance.location,
      'totalDeposits': instance.totalDeposits,
      'totalRemaining': instance.totalRemaining,
    };

OfferReportResponse _$OfferReportResponseFromJson(Map<String, dynamic> json) =>
    OfferReportResponse(
      json['offer_id'] as String?,
      json['offer_offerName'] as String?,
      json['offer_startDateTime'] as String?,
      json['offer_endDateTime'] as String?,
      json['offer_discountPercentage'] as String?,
      json['offer_usageCount'] as String?,
      (json['totalrevenue'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OfferReportResponseToJson(
        OfferReportResponse instance) =>
    <String, dynamic>{
      'offer_id': instance.offerId,
      'offer_offerName': instance.name,
      'offer_startDateTime': instance.startDateTime,
      'offer_endDateTime': instance.enddateTime,
      'offer_discountPercentage': instance.discount,
      'offer_usageCount': instance.totalRevenue,
      'totalrevenue': instance.usageCount,
    };

SharableOfferReportResponse _$SharableOfferReportResponseFromJson(
        Map<String, dynamic> json) =>
    SharableOfferReportResponse(
      json['sharableOffer_id'] as String?,
      json['sharableOffer_offerName'] as String?,
      json['sharableOffer_startDateTime'] as String?,
      json['sharableOffer_endDateTime'] as String?,
      json['sharableOffer_discountPercentage'] as String?,
      json['sharableOffer_usageCount'] as String?,
      (json['totalrevenue'] as num?)?.toInt(),
    );

Map<String, dynamic> _$SharableOfferReportResponseToJson(
        SharableOfferReportResponse instance) =>
    <String, dynamic>{
      'sharableOffer_id': instance.offerId,
      'sharableOffer_offerName': instance.name,
      'sharableOffer_startDateTime': instance.startDateTime,
      'sharableOffer_endDateTime': instance.enddateTime,
      'sharableOffer_discountPercentage': instance.discount,
      'sharableOffer_usageCount': instance.totalRevenue,
      'totalrevenue': instance.usageCount,
    };

FinancialOrdersResponse _$FinancialOrdersResponseFromJson(
        Map<String, dynamic> json) =>
    FinancialOrdersResponse(
      json['totalRevenue'] as String?,
      json['orderStatusCounts'] == null
          ? null
          : ReportResponse.fromJson(
              json['orderStatusCounts'] as Map<String, dynamic>),
      (json['orderReports'] as List<dynamic>?)
          ?.map(
              (e) => OrderFinancialResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FinancialOrdersResponseToJson(
        FinancialOrdersResponse instance) =>
    <String, dynamic>{
      'totalRevenue': instance.totalRevenue,
      'orderStatusCounts': instance.orderStatusCounts,
      'orderReports': instance.orderReports,
    };

OrderFinancialResponse _$OrderFinancialResponseFromJson(
        Map<String, dynamic> json) =>
    OrderFinancialResponse(
      json['orderId'] as String?,
      json['paymentStatus'] as String?,
      json['status'] as String?,
      (json['refundAmount'] as num?)?.toDouble(),
      (json['revenue'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$OrderFinancialResponseToJson(
        OrderFinancialResponse instance) =>
    <String, dynamic>{
      'orderId': instance.orderId,
      'paymentStatus': instance.paymentStatus,
      'status': instance.status,
      'refundAmount': instance.refundAmount,
      'revenue': instance.revenue,
    };

UserResponse _$UserResponseFromJson(Map<String, dynamic> json) => UserResponse(
      json['id'] as String?,
      json['username'] as String?,
      json['email'] as String?,
      json['role'] as String?,
      json['image'] as String?,
    );

Map<String, dynamic> _$UserResponseToJson(UserResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'email': instance.email,
      'role': instance.role,
      'image': instance.image,
    };

EmployeeOrdersResponse _$EmployeeOrdersResponseFromJson(
        Map<String, dynamic> json) =>
    EmployeeOrdersResponse(
      json['userId'] as String?,
      json['username'] as String?,
      json['email'] as String?,
      json['role'] as String?,
      json['orderCount'] as String?,
      json['branchName'] as String?,
      json['branchId'] as String?,
    );

Map<String, dynamic> _$EmployeeOrdersResponseToJson(
        EmployeeOrdersResponse instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'username': instance.username,
      'email': instance.email,
      'role': instance.role,
      'orderCount': instance.orderCount,
      'branchName': instance.branchName,
      'branchId': instance.branchId,
    };

ReviewResponse _$ReviewResponseFromJson(Map<String, dynamic> json) =>
    ReviewResponse(
      json['id'] as String?,
      (json['rating'] as num?)?.toInt(),
      json['imageOrder'] as String?,
      json['commentBefore'] as String?,
      json['commenAfter'] as String?,
      json['reviewer'] == null
          ? null
          : UserResponse.fromJson(json['reviewer'] as Map<String, dynamic>),
      json['artist'] == null
          ? null
          : UserResponse.fromJson(json['artist'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ReviewResponseToJson(ReviewResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'rating': instance.rating,
      'imageOrder': instance.imageOrder,
      'commentBefore': instance.commentBefore,
      'commenAfter': instance.commenAfter,
      'reviewer': instance.reviewer,
      'artist': instance.artist,
    };

GiftCouponResponse _$GiftCouponResponseFromJson(Map<String, dynamic> json) =>
    GiftCouponResponse(
      json['id'] as String?,
      json['couponCode'] as String?,
      json['createdAt'] as String?,
      json['startDateTime'] as String?,
      json['endDateTime'] as String?,
      json['isRedeemed'] as bool?,
      (json['totalServicesCount'] as num?)?.toInt(),
      (json['remainingServicesCount'] as num?)?.toInt(),
      (json['usedServicesCount'] as num?)?.toInt(),
      (json['giftedServices'] as num?)?.toInt(),
      json['sharableOffer'] == null
          ? null
          : OfferResponse.fromJson(
              json['sharableOffer'] as Map<String, dynamic>),
      json['ownedBy'] == null
          ? null
          : CustomerResponse.fromJson(json['ownedBy'] as Map<String, dynamic>),
      (json['services'] as List<dynamic>?)
          ?.map((e) => ServiceResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['leftServices'] as List<dynamic>?)
          ?.map((e) => ServiceResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['usedServices'] as List<dynamic>?)
          ?.map((e) => ServiceResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GiftCouponResponseToJson(GiftCouponResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'couponCode': instance.couponCode,
      'createdAt': instance.createdAt,
      'startDateTime': instance.startDateTime,
      'endDateTime': instance.endDateTime,
      'isRedeemed': instance.isRedeemed,
      'totalServicesCount': instance.totalServicesCount,
      'remainingServicesCount': instance.remainingServicesCount,
      'usedServicesCount': instance.usedServicesCount,
      'giftedServices': instance.giftedServices,
      'sharableOffer': instance.sharableOffer,
      'ownedBy': instance.ownedBy,
      'services': instance.services,
      'leftServices': instance.leftServices,
      'usedServices': instance.usedServices,
    };

OrderActionResponse _$OrderActionResponseFromJson(Map<String, dynamic> json) =>
    OrderActionResponse(
      json['id'] as String?,
      json['actionAr'] as String?,
      json['actionEn'] as String?,
      json['createdAt'] as String?,
      json['branch'] == null
          ? null
          : BranchResponse.fromJson(json['branch'] as Map<String, dynamic>),
      json['createdBy'] == null
          ? null
          : UserResponse.fromJson(json['createdBy'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$OrderActionResponseToJson(
        OrderActionResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'actionAr': instance.actionAr,
      'actionEn': instance.actionEn,
      'createdAt': instance.createdAt,
      'branch': instance.branch,
      'createdBy': instance.createdBy,
    };

SearchFilterResponse _$SearchFilterResponseFromJson(
        Map<String, dynamic> json) =>
    SearchFilterResponse(
      (json['customers'] as List<dynamic>?)
          ?.map((e) => CustomerResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['orders'] as List<dynamic>?)
          ?.map((e) => OrderResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$SearchFilterResponseToJson(
        SearchFilterResponse instance) =>
    <String, dynamic>{
      'customers': instance.customers,
      'orders': instance.orders,
    };
