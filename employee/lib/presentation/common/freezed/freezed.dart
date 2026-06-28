// ignore: depend_on_referenced_packages
import 'dart:io';

import 'package:easybook/domain/models/backend_models.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart'; // ignore: depend_on_referenced_packages

import '../../../app/app_enums.dart';
import '../../../data/local/system_lookup.dart';
part 'freezed.freezed.dart';

/* -------------------------------------------------------------------------- */
/*                                Login Object                                */
/* -------------------------------------------------------------------------- */
@freezed
class LoginObject with _$LoginObject {
  factory LoginObject(
    TextEditingController emailController,
    TextEditingController passwordController,
    bool showPassword,
    bool rememberMe,
  ) = _LoginObject;
}

/* -------------------------------------------------------------------------- */
/*                               Register Object                              */
/* -------------------------------------------------------------------------- */
@freezed
class RegisterObject with _$RegisterObject {
  factory RegisterObject(
    TextEditingController nameController,
    TextEditingController emailController,
    TextEditingController phoneController,
    TextEditingController passwordController,
    TextEditingController confirmPasswordController,
    bool acceptTerms,
    bool showPassword,
    bool showRePassword,
  ) = _RegisterObject;
}


/* -------------------------------------------------------------------------- */
/*                           Forget Password Object                           */
/* -------------------------------------------------------------------------- */
@freezed
class ForgetPasswordObject with _$ForgetPasswordObject {
  factory ForgetPasswordObject(
    TextEditingController emailController,
    TextEditingController passwordController,
    TextEditingController confirmPasswordController,
    String otp,
    bool showPassword,
    bool showConfirmPassword,
  ) = _ForgetPasswordObject;
}


/* -------------------------------------------------------------------------- */
/*                               Service Object                               */
/* -------------------------------------------------------------------------- */
@freezed
class ServiceObject with _$ServiceObject {
  factory ServiceObject(
    TextEditingController arName,
    TextEditingController enName,
    TextEditingController price,
    TextEditingController servicePeriod,
    TextEditingController rootoshNumber,
    TextEditingController expiresAt,
    int rootoshs,
    int monthsToExpire,
    Duration? servicePeriodDuration,
    File? icon,
  ) = _ServiceObject;
}

/* -------------------------------------------------------------------------- */
/*                                Offer Object                                */
/* -------------------------------------------------------------------------- */
@freezed
class OfferObject with _$OfferObject {
  factory OfferObject(
    TextEditingController arNameController,
    TextEditingController enNameController,    
    TextEditingController startsDateController,
    TextEditingController expiresDateController,
    TextEditingController startsTimeController,
    TextEditingController expiresTimeController,
    TextEditingController percentageController,
    int percentage,
    double totalValue,
    double totalAfterDiscount,
    DateTime? startsDate,
    DateTime? expiresDate,
    DateTime? startsTime,
    DateTime? expiresTime,
    List<SystemService> services,
    List<Branch> branches,
  ) = _OfferObject;
}

/* -------------------------------------------------------------------------- */
/*                              Paginaion Object                              */
/* -------------------------------------------------------------------------- */
@freezed
class PaginationObject with _$PaginationObject {
  factory PaginationObject(
    int limit,
    int currentPage,
    bool reachedMaxPages,
    String sortBy,
    SortType order,
    OrderStatus? orderStatus,
    OrderPaymentStatus? paymentStatus,
    String? serviceId,
    String? employeeName,
  ) = _PaginationObject;
}

/* -------------------------------------------------------------------------- */
/*                               Employee Object                              */
/* -------------------------------------------------------------------------- */
@freezed
class EmployeeObject with _$EmployeeObject {
  factory EmployeeObject(
    TextEditingController arNameController,
    TextEditingController enNameController,    
    TextEditingController emailController,    
    TextEditingController phoneController,    
    TextEditingController passwordController,    
    TextEditingController workingHoursController,
    TextEditingController branchController,    
    TextEditingController typeController,    
    TextEditingController positionController,    
    String countryCode,
    int workingHours,
    Branch? branch,    
    EmployeeType? type,    
    EmployeePosition? position,    
    File? image,
  ) = _EmployeeObject;
}

/* -------------------------------------------------------------------------- */
/*                             Reservation Object                             */
/* -------------------------------------------------------------------------- */
@freezed
class ReservationObject with _$ReservationObject {
  factory ReservationObject(    
    String countryCode,
    double totalCost,
    Duration totalDuration,
    DateTime? clientBirthdate,
    DateTime? date,
    DateTime? time,
    File? deposit,
    Branch? branch,    
    Offer? offer,    
    PaymentMethod? paymentMethod,    
    List<SystemService> services,
    TextEditingController clientNameController,    
    TextEditingController phoneController,       
    TextEditingController notesController,       
  ) = _ReservationObject;
}



/* -------------------------------------------------------------------------- */
/*                              Time Farme Object                             */
/* -------------------------------------------------------------------------- */
@freezed
class WeekTimeFrameObject with _$WeekTimeFrameObject {
  factory WeekTimeFrameObject(
    WeekDay? selectedDay,
    List<DayTimeFrameObject> daysFrames
  ) = _WeekTimeFrameObject;
}

@freezed
class DayTimeFrameObject with _$DayTimeFrameObject {
  factory DayTimeFrameObject(
    WeekDay day,
    List<TimeSlot> activePeriods,

  ) = _DayTimeFrameObject;
}

