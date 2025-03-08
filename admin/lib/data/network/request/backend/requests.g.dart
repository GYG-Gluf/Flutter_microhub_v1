// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'requests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BranchRequest _$BranchRequestFromJson(Map<String, dynamic> json) =>
    BranchRequest(
      json['name'] as String,
      json['location'] as String,
    );

Map<String, dynamic> _$BranchRequestToJson(BranchRequest instance) =>
    <String, dynamic>{
      'name': instance.name,
      'location': instance.location,
    };

BranchTimeFrameRequest _$BranchTimeFrameRequestFromJson(
        Map<String, dynamic> json) =>
    BranchTimeFrameRequest(
      json['dayOfWeek'] as String,
      (json['workingHours'] as List<dynamic>).map((e) => e as String).toList(),
      json['timezone'] as String,
    );

Map<String, dynamic> _$BranchTimeFrameRequestToJson(
        BranchTimeFrameRequest instance) =>
    <String, dynamic>{
      'dayOfWeek': instance.dayOfWeek,
      'workingHours': instance.workingHours,
      'timezone': instance.timezone,
    };

PaymentMethodRequest _$PaymentMethodRequestFromJson(
        Map<String, dynamic> json) =>
    PaymentMethodRequest(
      json['methodEnglish'] as String,
      json['methodArabic'] as String,
    );

Map<String, dynamic> _$PaymentMethodRequestToJson(
        PaymentMethodRequest instance) =>
    <String, dynamic>{
      'methodEnglish': instance.methodEnglish,
      'methodArabic': instance.methodArabic,
    };

EmployeePositionRequest _$EmployeePositionRequestFromJson(
        Map<String, dynamic> json) =>
    EmployeePositionRequest(
      $enumDecode(_$UserRoleEnumMap, json['postion']),
      json['positionInEnglish'] as String,
      json['positionInArabic'] as String,
    );

Map<String, dynamic> _$EmployeePositionRequestToJson(
        EmployeePositionRequest instance) =>
    <String, dynamic>{
      'postion': _$UserRoleEnumMap[instance.postion]!,
      'positionInEnglish': instance.positionInEnglish,
      'positionInArabic': instance.positionInArabic,
    };

const _$UserRoleEnumMap = {
  UserRole.ADMIN: 'ADMIN',
  UserRole.SUPERADMIN: 'SUPERADMIN',
  UserRole.COORDINATOR: 'COORDINATOR',
  UserRole.RECEPTIONIST: 'RECEPTIONIST',
  UserRole.ACCOUNTANT: 'ACCOUNTANT',
  UserRole.ARTIST: 'ARTIST',
  UserRole.ARTISTMANAGER: 'ARTISTMANAGER',
};

EmployeeRequest _$EmployeeRequestFromJson(Map<String, dynamic> json) =>
    EmployeeRequest(
      json['arabic_Name'] as String,
      json['english_Name'] as String,
      json['branchId'] as String,
      json['position'] as String,
      json['employeeType'] as String,
      json['email'] as String,
      json['countryCode'] as String,
      json['phoneNumber'] as String,
      json['password'] as String?,
      json['available'] as String,
      (json['workingHours'] as num).toInt(),
    );

Map<String, dynamic> _$EmployeeRequestToJson(EmployeeRequest instance) =>
    <String, dynamic>{
      'arabic_Name': instance.arabicName,
      'english_Name': instance.englishName,
      'branchId': instance.branchId,
      'position': instance.position,
      'employeeType': instance.employeeType,
      'email': instance.email,
      'countryCode': instance.countryCode,
      'phoneNumber': instance.phoneNumber,
      'password': instance.password,
      'available': instance.available,
      'workingHours': instance.workingHours,
    };

EmployeeTypeRequest _$EmployeeTypeRequestFromJson(Map<String, dynamic> json) =>
    EmployeeTypeRequest(
      json['typeEnglish'] as String,
      json['typeArabic'] as String,
    );

Map<String, dynamic> _$EmployeeTypeRequestToJson(
        EmployeeTypeRequest instance) =>
    <String, dynamic>{
      'typeEnglish': instance.typeEnglish,
      'typeArabic': instance.typeArabic,
    };

LoginRequest _$LoginRequestFromJson(Map<String, dynamic> json) => LoginRequest(
      json['email'] as String,
      json['password'] as String,
    );

Map<String, dynamic> _$LoginRequestToJson(LoginRequest instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
    };

PaginationRequest _$PaginationRequestFromJson(Map<String, dynamic> json) =>
    PaginationRequest(
      page: (json['page'] as num?)?.toInt(),
      file: json['file'] as String?,
      limit: (json['limit'] as num?)?.toInt(),
      sortBy: json['sortBy'] as String?,
      branchId: json['branchId'] as String?,
      employeeId: json['employeeId'] as String?,
      dayOfWeek: json['dayOfWeek'] as String?,
      dayDate: json['dayDate'] as String?,
      fromDate: json['fromDate'] as String?,
      toDate: json['toDate'] as String?,
      orderId: json['orderId'] as String?,
      customerId: json['customerId'] as String?,
      filterText: json['filterText'] as String?,
      orderStatus: json['orderStatus'] as String?,
      payment: json['payment'] as String?,
      paymentStatus: json['paymentStatus'] as String?,
      branch: json['branch'] as String?,
      serviceId: json['serviceId'] as String?,
      order: $enumDecodeNullable(_$SortTypeEnumMap, json['order']),
      sort: json['sort'] as String?,
      keyword: json['keyword'] as String?,
      role: json['role'] as String?,
      timeZoneName: json['timeZoneName'] as String?,
    );

Map<String, dynamic> _$PaginationRequestToJson(PaginationRequest instance) =>
    <String, dynamic>{
      if (instance.file case final value?) 'file': value,
      if (instance.page case final value?) 'page': value,
      if (instance.limit case final value?) 'limit': value,
      if (instance.keyword case final value?) 'keyword': value,
      if (instance.sortBy case final value?) 'sortBy': value,
      if (instance.branchId case final value?) 'branchId': value,
      if (instance.employeeId case final value?) 'employeeId': value,
      if (instance.dayOfWeek case final value?) 'dayOfWeek': value,
      if (instance.dayDate case final value?) 'dayDate': value,
      if (instance.fromDate case final value?) 'fromDate': value,
      if (instance.toDate case final value?) 'toDate': value,
      if (instance.orderId case final value?) 'orderId': value,
      if (instance.filterText case final value?) 'filterText': value,
      if (instance.orderStatus case final value?) 'orderStatus': value,
      if (instance.payment case final value?) 'payment': value,
      if (instance.paymentStatus case final value?) 'paymentStatus': value,
      if (instance.branch case final value?) 'branch': value,
      if (instance.customerId case final value?) 'customerId': value,
      if (instance.serviceId case final value?) 'serviceId': value,
      if (_$SortTypeEnumMap[instance.order] case final value?) 'order': value,
      if (instance.sort case final value?) 'sort': value,
      if (instance.role case final value?) 'role': value,
      if (instance.timeZoneName case final value?) 'timeZoneName': value,
    };

const _$SortTypeEnumMap = {
  SortType.ASC: 'ASC',
  SortType.DESC: 'DESC',
};

DateRangeRequest _$DateRangeRequestFromJson(Map<String, dynamic> json) =>
    DateRangeRequest(
      fromDate: json['fromDate'] as String?,
      toDate: json['toDate'] as String?,
    );

Map<String, dynamic> _$DateRangeRequestToJson(DateRangeRequest instance) =>
    <String, dynamic>{
      'fromDate': instance.fromDate,
      'toDate': instance.toDate,
    };

RegisterRequest _$RegisterRequestFromJson(Map<String, dynamic> json) =>
    RegisterRequest(
      json['username'] as String,
      json['email'] as String,
      json['phone'] as String,
      json['password'] as String,
      json['role'] as String,
    );

Map<String, dynamic> _$RegisterRequestToJson(RegisterRequest instance) =>
    <String, dynamic>{
      'username': instance.username,
      'email': instance.email,
      'phone': instance.phone,
      'password': instance.password,
      'role': instance.role,
    };

ServiceRequest _$ServiceRequestFromJson(Map<String, dynamic> json) =>
    ServiceRequest(
      json['arabic_Name'] as String,
      json['english_Name'] as String,
      (json['duration_Mins'] as num).toInt(),
      (json['rootosh_Number'] as num).toInt(),
      (json['months_To_Expire'] as num).toInt(),
      (json['price'] as num).toDouble(),
    );

Map<String, dynamic> _$ServiceRequestToJson(ServiceRequest instance) =>
    <String, dynamic>{
      'arabic_Name': instance.arabicName,
      'english_Name': instance.englishName,
      'duration_Mins': instance.durationMins,
      'rootosh_Number': instance.rootoshNumber,
      'months_To_Expire': instance.monthsToExpire,
      'price': instance.price,
    };

RootoshRequest _$RootoshRequestFromJson(Map<String, dynamic> json) =>
    RootoshRequest(
      json['serviceId'] as String,
      json['arabic_Name'] as String,
      json['english_Name'] as String,
      json['description'] as String,
      (json['duration_Mins'] as num).toInt(),
      (json['expireduration'] as num).toInt(),
    );

Map<String, dynamic> _$RootoshRequestToJson(RootoshRequest instance) =>
    <String, dynamic>{
      'serviceId': instance.serviceId,
      'arabic_Name': instance.arabicName,
      'english_Name': instance.englishName,
      'description': instance.description,
      'duration_Mins': instance.durationMins,
      'expireduration': instance.monthsToExpire,
    };

OfferRequest _$OfferRequestFromJson(Map<String, dynamic> json) => OfferRequest(
      json['offerName'] as String,
      DateTime.parse(json['startDateTime'] as String),
      DateTime.parse(json['endDateTime'] as String),
      (json['discountPercentage'] as num).toDouble(),
      (json['serviceIds'] as List<dynamic>).map((e) => e as String).toList(),
      (json['branchIds'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$OfferRequestToJson(OfferRequest instance) =>
    <String, dynamic>{
      'offerName': instance.offerName,
      'startDateTime': instance.startDateTime.toIso8601String(),
      'endDateTime': instance.endDateTime.toIso8601String(),
      'discountPercentage': instance.discountPercentage,
      'serviceIds': instance.serviceIds,
      'branchIds': instance.branchIds,
    };

ReservationRequest _$ReservationRequestFromJson(Map<String, dynamic> json) =>
    ReservationRequest(
      json['branchId'] as String,
      json['paymentId'] as String,
      json['offerId'] as String?,
      json['country_Code'] as String,
      json['phoneNumber'] as String,
      json['fullName'] as String,
      json['dateOfBirth'] as String,
      json['customStartTime'] as String?,
      json['customEndTime'] as String?,
      json['day'] as String,
      json['notes'] as String,
      json['sharableOfferId'] as String?,
      json['couponCode'] as String?,
      json['rootosh'] as String?,
      (json['deposit'] as num).toDouble(),
      (json['servicesIds'] as List<dynamic>).map((e) => e as String).toList(),
      (json['rootoshIds'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$ReservationRequestToJson(ReservationRequest instance) =>
    <String, dynamic>{
      'branchId': instance.branchId,
      'paymentId': instance.paymentId,
      'offerId': instance.offerId,
      'country_Code': instance.countryCode,
      'phoneNumber': instance.phoneNumber,
      'fullName': instance.fullName,
      'dateOfBirth': instance.dateOfBirth,
      'customStartTime': instance.customStartTime,
      'customEndTime': instance.customEndTime,
      'day': instance.day,
      'notes': instance.notes,
      'sharableOfferId': instance.sharableOfferId,
      'couponCode': instance.couponCode,
      'rootosh': instance.rootosh,
      'deposit': instance.deposit,
      'servicesIds': instance.servicesIds,
      'rootoshIds': instance.rootoshIds,
    };

CutomerRequest _$CutomerRequestFromJson(Map<String, dynamic> json) =>
    CutomerRequest(
      json['country_Code'] as String,
      json['phoneNumber'] as String,
      json['fullName'] as String,
      json['dateOfBirth'] as String,
    );

Map<String, dynamic> _$CutomerRequestToJson(CutomerRequest instance) =>
    <String, dynamic>{
      'country_Code': instance.countryCode,
      'phoneNumber': instance.phoneNumber,
      'fullName': instance.fullName,
      'dateOfBirth': instance.dateOfBirth,
    };

ReviewRequest _$ReviewRequestFromJson(Map<String, dynamic> json) =>
    ReviewRequest(
      (json['newestRating'] as num).toInt(),
      (json['oldestRating'] as num).toInt(),
      json['order'] as String,
      json['comment_Before'] as String,
      json['comment_After'] as String,
    );

Map<String, dynamic> _$ReviewRequestToJson(ReviewRequest instance) =>
    <String, dynamic>{
      'order': instance.order,
      'oldestRating': instance.oldestRating,
      'newestRating': instance.newestRating,
      'comment_Before': instance.commentBefore,
      'comment_After': instance.commentAfter,
    };
