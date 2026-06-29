import 'package:json_annotation/json_annotation.dart';

import '../../../../app/app_enums.dart';

part 'requests.g.dart';

/* -------------------------------------------------------------------------- */
/*                                  Branches                                  */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class BranchRequest {
  final String name;
  final String location;

  BranchRequest(this.name, this.location);

  Map<String, dynamic> toJson() => _$BranchRequestToJson(this);
}

@JsonSerializable()
class BranchTimeFrameRequest {
  final String dayOfWeek;
  final List<String> workingHours;
 final  String timezone  ;

  BranchTimeFrameRequest(this.dayOfWeek, this.workingHours,this.timezone);

  Map<String, dynamic> toJson() => _$BranchTimeFrameRequestToJson(this);
}

/* -------------------------------------------------------------------------- */
/*                           Payment Method Request                           */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class PaymentMethodRequest {
  final String methodEnglish;
  final String methodArabic;

  PaymentMethodRequest(this.methodEnglish, this.methodArabic);

  Map<String, dynamic> toJson() => _$PaymentMethodRequestToJson(this);
}

/* -------------------------------------------------------------------------- */
/*                          Employee Position Request                         */
/* -------------------------------------------------------------------------- */

@JsonSerializable()
class EmployeePositionRequest {
  final UserRole postion;
  final String positionInEnglish;
  final String positionInArabic;

  EmployeePositionRequest(
    this.postion,
    this.positionInEnglish,
    this.positionInArabic,
  );

  Map<String, dynamic> toJson() => _$EmployeePositionRequestToJson(this);
}

/* -------------------------------------------------------------------------- */
/*                              Employee Request                              */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class EmployeeRequest {
  @JsonKey(name: "arabic_Name")
  final String arabicName;
  @JsonKey(name: "english_Name")
  final String englishName;
  final String branchId;
  final String position;
  final String employeeType;
  final String email;
  final String countryCode;
  final String phoneNumber;
  final String? password;
  final String available;
  final int workingHours;

  EmployeeRequest(
    this.arabicName,
    this.englishName,
    this.branchId,
    this.position,
    this.employeeType,
    this.email,
    this.countryCode,
    this.phoneNumber,
    this.password,
    this.available,
    this.workingHours,
  );

  Map<String, dynamic> toJson() => _$EmployeeRequestToJson(this);
}

/* -------------------------------------------------------------------------- */
/*                            Employee Type request                           */
/* -------------------------------------------------------------------------- */

@JsonSerializable()
class EmployeeTypeRequest {
  final String typeEnglish;
  final String typeArabic;

  EmployeeTypeRequest(this.typeEnglish, this.typeArabic);

  Map<String, dynamic> toJson() => _$EmployeeTypeRequestToJson(this);
}

/* -------------------------------------------------------------------------- */
/*                                    Login                                   */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class LoginRequest {
  final String email;
  final String password;

  LoginRequest(this.email, this.password);

  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

/* -------------------------------------------------------------------------- */
/*                             Pagination Request                             */
/* -------------------------------------------------------------------------- */
@JsonSerializable(
  includeIfNull: false,
)
class PaginationRequest {
  final String? file;
  final int? page;
  final int? limit;
  final String? keyword;
  final String? sortBy;
  final String? branchId;
  final String? employeeId;
  final String? dayOfWeek;
  final String? dayDate;
  final String? fromDate;
  final String? toDate;
  final String? orderId;
  final String? filterText;
  final String? orderStatus;
  final String? payment;
  final String? paymentStatus;
  final String? branch;
  final String? customerId;
  final String? serviceId;
  final SortType? order;
  final String? sort;
  final String? role;
  final String? timeZoneName;


  PaginationRequest({
    this.page,
    this.file,
    this.limit,
    this.sortBy,
    this.branchId,
    this.employeeId,
    this.dayOfWeek,
    this.dayDate,
    this.fromDate,
    this.toDate,
    this.orderId,
    this.customerId,
    this.filterText,
    this.orderStatus,
    this.payment,
    this.paymentStatus,
    this.branch,
    this.serviceId,
    this.order,
    this.sort,
    this.keyword,
    this.role,
    this.timeZoneName,
  });

  Map<String, dynamic> toJson() {
    final result = _$PaginationRequestToJson(this);
    result
        .removeWhere((key, value) => value == null || value.toString().isEmpty);
    return result;
  }
}

/* -------------------------------------------------------------------------- */
/*                             Date Range Request                             */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class DateRangeRequest {
  final String? fromDate;
  final String? toDate;

  DateRangeRequest({
    this.fromDate,
    this.toDate,
  });

  Map<String, dynamic> toJson() {
    final result = _$DateRangeRequestToJson(this);
    result
        .removeWhere((key, value) => value == null || value.toString().isEmpty);
    return result;
  }
}

/* -------------------------------------------------------------------------- */
/*                                  Register                                  */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class RegisterRequest {
  final String username;
  final String email;
  final String phone;
  final String password;
  final String role;

  RegisterRequest(
      this.username, this.email, this.phone, this.password, this.role);
  Map<String, dynamic> toJson() => _$RegisterRequestToJson(this);
}

/* -------------------------------------------------------------------------- */
/*                                  Services                                  */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class ServiceRequest {
  @JsonKey(name: "arabic_Name")
  final String arabicName;
  @JsonKey(name: "english_Name")
  final String englishName;
  @JsonKey(name: "duration_Mins")
  final int durationMins;
  @JsonKey(name: "rootosh_Number")
  final int rootoshNumber;
  @JsonKey(name: "months_To_Expire")
  final int monthsToExpire;
  final double price;

  ServiceRequest(
    this.arabicName,
    this.englishName,
    this.durationMins,
    this.rootoshNumber,
    this.monthsToExpire,
    this.price,
  );

  Map<String, dynamic> toJson() => _$ServiceRequestToJson(this);
}

@JsonSerializable()
class RootoshRequest {
  @JsonKey(name: "serviceId")
  final String serviceId;
  @JsonKey(name: "arabic_Name")
  final String arabicName;
  @JsonKey(name: "english_Name")
  final String englishName;
  @JsonKey(name: "description")
  final String description;
  @JsonKey(name: "duration_Mins")
  final int durationMins;
  @JsonKey(name: "expireduration")
  final int monthsToExpire;

  RootoshRequest(
    this.serviceId,
    this.arabicName,
    this.englishName,
    this.description,
    this.durationMins,
    this.monthsToExpire,
  );

  Map<String, dynamic> toJson() => _$RootoshRequestToJson(this);
}

/* -------------------------------------------------------------------------- */
/*                                Offer Request                               */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class OfferRequest {
  final String offerName;
  final DateTime startDateTime;
  final DateTime endDateTime;
  final double discountPercentage;
  final List<String> serviceIds;
  final List<String> branchIds;

  OfferRequest(
    this.offerName,
    this.startDateTime,
    this.endDateTime,
    this.discountPercentage,
    this.serviceIds,
    this.branchIds,
  );

  Map<String, dynamic> toJson() => _$OfferRequestToJson(this);
}

/* -------------------------------------------------------------------------- */
/*                            Reservations Request                            */
/* -------------------------------------------------------------------------- */

@JsonSerializable()
class ReservationRequest {
  final String branchId;
  final String paymentId;
  final String? offerId;
  @JsonKey(name: "country_Code")
  final String countryCode;
  final String phoneNumber;
  final String fullName;
  final String dateOfBirth;
  final String? customStartTime;
  final String? customEndTime;
  final String day;

  final String notes;
  final String? sharableOfferId;
  final String? couponCode;
  final String? rootosh;
  final double deposit;
  final List<String> servicesIds;
  final List<String> rootoshIds;
  final String? colorCode;

  ReservationRequest(
    this.branchId,
    this.paymentId,
    this.offerId,
    this.countryCode,
    this.phoneNumber,
    this.fullName,
    this.dateOfBirth,
    this.customStartTime,
    this.customEndTime,
    this.day,
    this.notes,
    this.sharableOfferId,
    this.couponCode,
    this.rootosh,
    this.deposit,
    this.servicesIds,
    this.rootoshIds,
    this.colorCode,
  );

  Map<String, dynamic> toJson() {
    final result = _$ReservationRequestToJson(this);
    result
        .removeWhere((key, value) => value == null || value.toString().isEmpty);
    return result;
  }
}

/* -------------------------------------------------------------------------- */
/*                              Customer Request                              */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class CutomerRequest {
  @JsonKey(name: "country_Code")
  final String countryCode;
  final String phoneNumber;
  final String fullName;
  final String dateOfBirth;

  CutomerRequest(
    this.countryCode,
    this.phoneNumber,
    this.fullName,
    this.dateOfBirth,
  );

  Map<String, dynamic> toJson() => _$CutomerRequestToJson(this);
}

/* -------------------------------------------------------------------------- */
/*                               Review Request                               */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class ReviewRequest {
  final String order;
  final int oldestRating;
  final int newestRating;
  @JsonKey(name: "comment_Before")
  final String commentBefore;
  @JsonKey(name: "comment_After")
  final String commentAfter;

  ReviewRequest(
    this.newestRating,
    this.oldestRating,
    this.order,
    this.commentBefore,
    this.commentAfter,
  );

  Map<String, dynamic> toJson() => _$ReviewRequestToJson(this);
}
