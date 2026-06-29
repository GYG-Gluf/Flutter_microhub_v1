import 'dart:io';

import 'package:dartz/dartz.dart';

import '../../../../data/network/handlers/failure.dart';
import '../../../../data/network/request/backend/requests.dart';
import '../../../models/backend_models.dart';
import '../../../repositories/backend_repository.dart';
import '../../base_usecase.dart';

class CreateReservationUseCase
    extends BaseUseCase<CreateReservationUseCaseInputs, Reservation> {
  final BackendRepository _repository;

  CreateReservationUseCase(this._repository);
  @override
  Future<Either<Failure, Reservation>> execute(
          CreateReservationUseCaseInputs input) async =>
      _repository.createReservation(input.request, input.image);
}

class CreateReservationUseCaseInputs {
  final String branchId;
  final String? offerId;
  final String paymentId;
  final String countryCode;
  final String phoneNumber;
  final String fullName;
  final DateTime dateOfBirth;
  final DateTime? customStartTime;
  final String day;

  // final TimeOfDay? customEndTime;
  final double deposit;
  final String notes;
  final String? sharableOfferId;
  final String? couponCode;
  final String? rootosh;
  final File? image;
  final List<String> servicesIds;
  final List<String> rootoshIds;
  final String? colorCode;

  CreateReservationUseCaseInputs({
    required this.branchId,
    this.offerId,
    required this.paymentId,
    required this.countryCode,
    required this.phoneNumber,
    required this.fullName,
    required this.dateOfBirth,
    required this.customStartTime,
    required this.day,
    // required this.customEndTime,
    required this.deposit,
    required this.notes,
    this.sharableOfferId,
    this.couponCode,
    this.rootosh,
    required this.image,
    required this.servicesIds,
    required this.rootoshIds,
    this.colorCode,
  });

  ReservationRequest get request => ReservationRequest(
        branchId,
        paymentId,
        offerId,
        countryCode,
        phoneNumber,
        fullName,
        dateOfBirth.toString(),
        customStartTime!.toString(),
        null,
        day,
        notes,
        sharableOfferId,
        couponCode,
        rootosh,
        deposit,
        servicesIds,
        rootoshIds,
        colorCode,
      );
}
