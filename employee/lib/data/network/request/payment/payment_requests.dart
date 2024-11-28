
import 'package:json_annotation/json_annotation.dart';

part 'payment_requests.g.dart';


/* -------------------------------------------------------------------------- */
/*                           Payment Details Request                          */
/* -------------------------------------------------------------------------- */
@JsonSerializable()
class PaymentBillingDataRequest {

  @JsonKey(name: "first_name")
  String firstName;
  @JsonKey(name: "last_name")
  String lastName;
  @JsonKey(name: "email")
  String email;
  @JsonKey(name: "apartment")
  String apartment;
  @JsonKey(name: "floor")
  String floor;
  @JsonKey(name: "street")
  String street;
  @JsonKey(name: "building")
  String building;
  @JsonKey(name: "phone_number")
  String phoneNumber;
  @JsonKey(name: "shipping_method")
  String shippingMethod;
  @JsonKey(name: "postal_code")
  String postalCode;
  @JsonKey(name: "city")
  String city;
  @JsonKey(name: "country")
  String country;
  @JsonKey(name: "state")
  String state;


  PaymentBillingDataRequest(
      this.firstName,
      this.lastName,
      this.email,
      this.apartment,
      this.floor,
      this.street,
      this.building,
      this.phoneNumber,
      this.shippingMethod,
      this.postalCode,
      this.city,
      this.country,
      this.state,
      );

  factory PaymentBillingDataRequest.fromJson(Map<String, dynamic> json) => _$PaymentBillingDataRequestFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentBillingDataRequestToJson(this);
}
