// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_requests.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentBillingDataRequest _$PaymentBillingDataRequestFromJson(
        Map<String, dynamic> json) =>
    PaymentBillingDataRequest(
      json['first_name'] as String,
      json['last_name'] as String,
      json['email'] as String,
      json['apartment'] as String,
      json['floor'] as String,
      json['street'] as String,
      json['building'] as String,
      json['phone_number'] as String,
      json['shipping_method'] as String,
      json['postal_code'] as String,
      json['city'] as String,
      json['country'] as String,
      json['state'] as String,
    );

Map<String, dynamic> _$PaymentBillingDataRequestToJson(
        PaymentBillingDataRequest instance) =>
    <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'apartment': instance.apartment,
      'floor': instance.floor,
      'street': instance.street,
      'building': instance.building,
      'phone_number': instance.phoneNumber,
      'shipping_method': instance.shippingMethod,
      'postal_code': instance.postalCode,
      'city': instance.city,
      'country': instance.country,
      'state': instance.state,
    };
