import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/data/mapper/backend_mapper.dart';
import 'package:easybook/data/response/backend_responses/backend_responses.dart';
import 'package:flutter/material.dart';

import '../../app/constants.dart';
import '../../domain/models/backend_models.dart';
import '../../domain/repositories/backend_repository.dart';
import '../data_source/backend_data_source.dart';
import '../network/handlers/error_handler.dart';
import '../network/handlers/failure.dart';
import '../network/network_services/network_info.dart';
import '../network/request/backend/requests.dart';

class BackendRepositoryImpl extends BackendRepository {
  final RemoteDataSource _remoteDataSource;
  final NetworkInfo _networkInfo;

  BackendRepositoryImpl(this._remoteDataSource, this._networkInfo);

  /* -------------------------------------------------------------------------- */
  /* Authentication                               */
  /* -------------------------------------------------------------------------- */
  @override
  Future<Either<Failure, AuthenticationResult>> login(
      LoginRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.login(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> deleteBranch(String branchId) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.deleteBranch(branchId);
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  @override
  Future<Either<Failure, void>> updateBranchActive(String branchId, bool isActive) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.updateBranchActive(branchId, isActive);
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, String>> forgetPassword(String email) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.forgetPassword(email);
        /* ------------------------------ Return Result ----------------------------- */
        return Right(response.resetToken.orEmpty());
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> verifyOtp(String token, String otp) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.verifyOtp(token, otp);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> resetPassword(
      String token, String newPassword) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.resetPassword(token, newPassword);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

/* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, String>> signup(RegisterRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.signup(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result =
            (response as Map<String, dynamic>)['id'] ?? Constants.empty;
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* -------------------------------------------------------------------------- */
  /* Branches                                  */
  /* -------------------------------------------------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<Branch>>> getBranches(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getBranches(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<Branch>(response)
            .toDomain((item) => BranchResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, Branch>> createBranch(
      BranchRequest request, dynamic image) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.createBranch(request, image);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, Branch>> editBranch(
      String id, BranchRequest request, dynamic image) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.editBranch(id, request, image);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<BranchWorkingDay>>> createBranchTimeFrame(
      String branchId, List<BranchTimeFrameRequest> request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.createBranchTimeFrame(branchId, request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<BranchWorkingDay>>> getBranchTimeFrame(
      String branchId) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getBranchTimeFrame(
            branchId, await getTimeZone());
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> editBranchTimeFrame(
      String branchId, BranchTimeFrameRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.editBranchTimeFrame(branchId, request);

        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  Future getTimeZone() async {
    // تم إيقاف سطر توقيت الجهاز المحلي وتثبيته على الرياض دائماً لحل مشكلة المواعيد
    // String timezone = (await FlutterTimezone.getLocalTimezone()).identifier;
    String timezone = "Asia/Riyadh"; 
    print("Current Timezone: $timezone");
    return timezone;
  }

  @override
  Future<Either<Failure, List<TimeSlot>>> branchAvailableTime(
      String branchId, int duration, DateTime date) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.branchAvailableTime(
            branchId, duration, date, await getTimeZone());
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, TimeSlot>> branchNearestTimeSlot(
    String branchId,
    List<String> services,
    List<String> rootosh,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.branchNearestTimeSlot(
            branchId, services, rootosh);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<ActiveTimeSlot>>> getBranchCalender(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getBranchCalender(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<ActiveTimeSlot>(response).toDomain(
            (item) => ActiveTimeSlotResponse.fromJson(item).toDomain());

        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* -------------------------------------------------------------------------- */
  /* System Services                               */
  /* -------------------------------------------------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<SystemService>>>
      getAvaialableServices(PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getServices(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<SystemService>(response)
            .toDomain((item) => ServiceResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, SystemService>> createService(
      ServiceRequest request, dynamic image) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.createService(request, image);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, SystemService>> updateService(
      String id, ServiceRequest request, dynamic image) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.updateService(id, request, image);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<SystemService>>> getDeletedServices() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getDeletedServices();
        return Right(response.map((s) => s.toDomain()).toList());
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  @override
  Future<Either<Failure, SystemService>> restoreService(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.restoreService(id);
        return Right(response.toDomain());
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  @override
  Future<Either<Failure, void>> hardDeleteService(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.hardDeleteService(id);
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> deleteService(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.deleteService(id);
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  @override
  Future<Either<Failure, void>> updateServiceActive(
      String id, bool isActive) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.updateServiceActive(id, isActive);
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<Branch>>> getDeletedBranches() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getDeletedBranches();
        return Right(response.map((b) => b.toDomain()).toList());
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  @override
  Future<Either<Failure, Branch>> restoreBranch(String branchId) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.restoreBranch(branchId);
        return Right(response.toDomain());
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  @override
  Future<Either<Failure, void>> hardDeleteBranch(String branchId) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.hardDeleteBranch(branchId);
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  /* --------------------------------- Offers --------------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<Offer>>> getOffers(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getOffers(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<Offer>(response)
            .toDomain((item) => OfferResponse.fromJson(item).toDomain());

        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<Offer>>> getActiveOffers(String branch) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getActiveOffers(branch);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, Offer>> createOffer(OfferRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.createOffer(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, Offer>> updateOffer(
      String id, OfferRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.updateOffer(id, request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> updateOfferActive(
      String id, bool active) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.updateOfferActive(id, active);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> deleteOffer(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.deleteOffer(id);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  /* ----------------------------- Sharable Offers ---------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<Offer>>> getSharableOffers(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getSharableOffers(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();

        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<Offer>>> getActiveSharableOffers(
      String branch) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.getActiveSharableOffers(branch);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, Offer>> createSharableOffer(
      OfferRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.createSharableOffer(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, Offer>> updateSharableOffer(
      String id, OfferRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.updateSharableOffer(id, request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> updateSharableOfferActive(
      String id, bool active) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.updateSharableOfferActive(id, active);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> deleteSharableOffer(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.deleteSharableOffer(id);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  /* --------------------------------- Rootosh -------------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<Rootosh>>> getRootosh(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getRootosh(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<Rootosh>(response)
            .toDomain((item) => RootoshResponse.fromJson(item).toDomain());

        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<Rootosh>>> getServiceRootosh(
      String serviceId) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getServiceRootosh(serviceId);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, Rootosh>> createRootosh(RootoshRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.createRootosh(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, Rootosh>> updateRootosh(
      String id, RootoshRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.updateRootosh(id, request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> deleteRootosh(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.deleteRootosh(id);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  /* ----------------------------- Payment Methods ---------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaymentMethod>> createPaymentMethod(
      PaymentMethodRequest request, dynamic image) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.createPaymentMethod(request, image);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<PaymentMethod>>> getPaymentMethods() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getPaymentMethods();

        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaymentMethod>> editPaymentMethod(
    String id,
    PaymentMethodRequest request,
    dynamic image,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.editPaymentMethod(id, request, image);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> deletePaymentMethod(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.deletePaymentMethod(id);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  /* --------------------------- Employee Positions --------------------------- */
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, EmployeeType>> createEmployeeType(
      EmployeeTypeRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.createEmployeeType(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<EmployeeType>>> getEmployeeTypes(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getEmployeesTypes(request);

        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, EmployeeType>> editEmployeeType(
      String id, EmployeeTypeRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.editEmployeeType(id, request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> deleteEmployeeType(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.deleteEmployeeType(id);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* -------------------------------------------------------------------------- */
  /* Employee Positions                           */
  /* -------------------------------------------------------------------------- */
  @override
  Future<Either<Failure, EmployeePosition>> createEmployeePosition(
      EmployeePositionRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.createEmployeePosition(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<EmployeePosition>>> getEmployeePositions(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getEmployeesPositions(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, EmployeePosition>> editEmployeePosition(
      String id, EmployeePositionRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.editEmployeePosition(id, request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> deleteEmployeePosition(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.deleteEmployeePosition(id);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* -------------------------------------------------------------------------- */
  /* Employees                                 */
  /* -------------------------------------------------------------------------- */
  @override
  Future<Either<Failure, Employee>> createEmployee(
      EmployeeRequest request, dynamic image) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.createEmployee(request, image);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, Employee>> getProfile() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getProfile();
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, Employee>> updateEmployee(
      String id, EmployeeRequest request, dynamic image) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.updateEmployee(id, request, image);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<Employee>>> getEmployees(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getEmployees(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<Employee>(response)
            .toDomain((item) => EmployeeResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<Employee>>> getTopArtists(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getTopArtists(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<Employee>>> getDeletedEmployees() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getDeletedEmployees();
        return Right(response.map((e) => e.toDomain()).toList());
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  @override
  Future<Either<Failure, Employee>> restoreEmployee(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.restoreEmployee(id);
        return Right(response.toDomain());
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  @override
  Future<Either<Failure, void>> hardDeleteEmployee(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.hardDeleteEmployee(id);
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> deleteEmployee(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.deleteEmployee(id);
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  @override
  Future<Either<Failure, void>> updateEmployeeActive(
      String id, bool isActive) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.updateEmployeeActive(id, isActive);
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  /* ------------------------------ Reservations ------------------------------ */
  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<Reservation>>> getReservations(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getReservations(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<Reservation>(response)
            .toDomain((item) => ReservationResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<OrderAction>>> getOrderActionHistory(
      String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.orderActionHistory(id);

        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<OrderAction>(response)
            .toDomain((item) => OrderActionResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */

        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<ReservationOrder>>> getOrders(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getOrders(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<ReservationOrder>(response)
            .toDomain((item) => OrderResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<ServicesReport>>>
      getServicesReportEmployee(PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getServicesReport(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<ServicesReport>(response).toDomain(
            (item) => ServicesReportResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, UnPaginationResult<ReservationOrder>>>
      getOrdersByEmployee(DateRangeRequest request, String empId) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getOrdersByEmployee(
          request,
          empId,
        );
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullUnPagination<ReservationOrder>(response)
            .toDomain((item) => OrderResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, UnPaginationResult<PaymentGetawayReport>>>
      getPaymentGetawayReport(PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getPaymentGetawayReport(
          request,
        );
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullUnPagination<PaymentGetawayReport>(response)
            .toDomain((item) =>
                PaymentGetawayReportResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, UnPaginationResult<ReservationOrder>>>
      getRefundedOrders(DateRangeRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getRefundedOrders(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullUnPagination<ReservationOrder>(response)
            .toDomain((item) => OrderResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<ReservationOrder>>> getArtistOrders(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getArtistOrders(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<ReservationOrder>(response)
            .toDomain((item) => OrderResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, ReservationOrder>> getOrder(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getOrder(id);

        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, Reservation>> createReservation(
    ReservationRequest request,
    dynamic image,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.createReservation(request, image);
        if (response.reservation == null) {
          return Left(DataSource.DEFAULT.getFailure());
        }
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.reservation!.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> changeReservationTime(
      String reservationId, String dateTime) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.changeReservationTime(reservationId, dateTime);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> changeReservationBranch(
    String reservationId,
    String branch,
    String startTime,
    String day,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.changeReservationBranch(
            reservationId, branch, startTime, day);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> changeRootoshReservationTime(
      String reservationId, String dateTime) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.changeRootoshReservationTime(
            reservationId, dateTime);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> assignOrder(
      String orderId, String artistId) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.assignOrder(orderId, artistId);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> changeOrderStatus(
      String orderId, String status, dynamic image) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.changeOrderStatus(orderId, status, image);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, ReservationOrder>> refundOrder(
    String orderId,
    String amount,
    String reason,
    String? paymentMethodId,
    dynamic image,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.refundOrderStatus(
          orderId,
          amount,
          reason,
          paymentMethodId,
          image,
        );

        return Right(response.toDomain());
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> cancelCoupon(String couponCode) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.cancelCoupon(couponCode);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> addReview(ReviewRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.addReview(request);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, void>> changeOrderPaymentStatus(
    String orderId,
    String status,
    String paymentId,
    dynamic image,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        await _remoteDataSource.changeOrderPaymentStatus(
            orderId, status, paymentId, image);
        /* ------------------------------ Return Result ----------------------------- */
        return const Right(null);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, Customer>> createCustomer(
      CutomerRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.createCustomer(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  @override
  Future<Either<Failure, PaginationResult<Customer>>> getAllCustomers(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getAllCustomers(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<Customer>(response)
            .toDomain((item) => CustomerResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* -------------------------------------------------------------------------- */
  /* Search Filter                               */
  /* -------------------------------------------------------------------------- */
  @override
  Future<Either<Failure, SearchFilter>> searchFilter(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.searchFilter(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  @override
  Future<Either<Failure, PaginationResult<OrderComment>>> customerComments(
      String id, PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.customerComments(id, request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<OrderComment>(response)
            .toDomain((item) => OrderCommentResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  @override
  Future<Either<Failure, PaginationResult<OrderComment>>> artistComments(
      String id, PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.artistComments(id, request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<OrderComment>(response)
            .toDomain((item) => OrderCommentResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

/* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, OrderComment>> getOrderComment(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getOrderComment(id);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, Customer>> getCustomer(String phone) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getCustomer(phone);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, OrderComment>> addComment(
    String orderId,
    String content,
    List<dynamic> images,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.addComment(orderId, content, images);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, bool>> firstTimeOrder(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.firstTimeOrder(id);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result =
            (((response as Map<String, dynamic>)["isFirstTime"] as bool?))
                .orFalse();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

/* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<Review>>> orderReview(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.orderReview(id);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

/* -------------------------------------------------------------------------- */
  /* Reports                                 */
  /* -------------------------------------------------------------------------- */
  @override
  Future<Either<Failure, Report>> getOrdersReport(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getOrdersReport(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }
  /* ------------------------------------ - ----------------------------------- */

  @override
  Future<Either<Failure, SystemServicesReport>> getSerivcesReport() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getServicesAnalysis();
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }
  /* ------------------------------------ - ----------------------------------- */

  @override
  Future<Either<Failure, HomeAnalysis>> getHomeAnalysis() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getHomeAnalysis();
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }
  /* ------------------------------------ - ----------------------------------- */

  @override
  Future<Either<Failure, PaginationResult<AdminReport>>> getAdminReport(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getAdminReport(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<AdminReport>(response)
            .toDomain((item) => AdminReportResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<BranchReport>>> branchsReport(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.branchsReport(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<OfferReport>>> offerReport() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.offerReport();
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<EmployeeOrdersReport>>> getEmployeeOrdersreport(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.getEmployeeOrdersreport(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<EmployeeOrdersReport>>>
      getCurrentEmployeeOrdersreport(PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.getCurrentEmployeeOrdersreport(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, ExcelReport>> getAdminReportExcel(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getAdminReportExcel(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullExcel<ExcelReport>(response).toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<ExcelHistory>>>
      getAdminReportExcelHistory(PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.getAdminReportExcelHistory(request);
        /* ----------------------------- Response Mapper ---------------------------- */

        final result = NunNullPagination<ExcelHistory>(response)
            .toDomain((item) => ExcelHistoryResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, ExcelReport>> getServicesReportExcel(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.getServicesReportExcel(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullExcel<ExcelReport>(response).toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, ExcelReport>> getPaymentGetawayReportExcel(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.getPaymentGetawayReportExcel(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullExcel<ExcelReport>(response).toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, FinancialOrders>> ordersFinancials(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.ordersFinancials(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<SharableOfferReport>>>
      sharableOfferReport() async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.sharableOfferReport();
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<TopReservation>>> getTopReservations(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getTopReservations(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, int>> getEmployeesCount(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getEmployeesCount(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result =
            (((response as Map<String, dynamic>)["count"] as int?)).orZero();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, int>> getBranchsCount(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getBranchsCount(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result =
            (((response as Map<String, dynamic>)["count"] as int?)).orZero();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, int>> getCustomersCount(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getCustomersCount(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result =
            (((response as Map<String, dynamic>)["count"] as int?)).orZero();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, int>> getServicesCount(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getServicesCount(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result =
            (((response as Map<String, dynamic>)["count"] as int?)).orZero();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* -------------------------------------------------------------------------- */
  /* Receipt                                  */
  /* -------------------------------------------------------------------------- */
  @override
  Future<Either<Failure, OrderReceipt>> createReservationReceipt(
    String reservatiodId,
    String message,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.createReservationReceipt(
            reservatiodId, message);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.receipt!.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<OrderReceipt>>> getReceipts(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getReceipts(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<OrderReceipt>(response)
            .toDomain((item) => OrderReceiptResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, OrderReceipt>> getReservationReceipt(
      String reservatiodId) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.getReservationReceipt(reservatiodId);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, List<OrderReceipt>>> getReservationRefundReceipt(
      String reservatiodId) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.getReservationRefundReceipt(reservatiodId);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.map((type) => type.toDomain()).toList();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* -------------------------------------------------------------------------- */
  /* Gift Coupons                                */
  /* -------------------------------------------------------------------------- */

  @override
  Future<Either<Failure, GiftCoupon>> createGiftCoupon(
    String orderId,
    String customerId,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.createGiftCoupon(orderId, customerId);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, GiftCoupon>> updateCouponServices(
    String id,
    List<String> services,
  ) async {
    if (await _networkInfo.isConnected) {
      try {
        final response =
            await _remoteDataSource.updateCouponServices(id, services);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, GiftCoupon>> getGiftCoupon(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getGiftCoupon(id);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, GiftCoupon>> getCouponByCode(String code) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getCouponByCode(code);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = response.toDomain();
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }

  /* ------------------------------------ - ----------------------------------- */

  /* ------------------------------------ - ----------------------------------- */
  @override
  Future<Either<Failure, PaginationResult<Review>>> getMyReviews(
      PaginationRequest request) async {
    if (await _networkInfo.isConnected) {
      try {
        final response = await _remoteDataSource.getReceipts(request);
        /* ----------------------------- Response Mapper ---------------------------- */
        final result = NunNullPagination<Review>(response)
            .toDomain((item) => ReviewResponse.fromJson(item).toDomain());
        /* ------------------------------ Return Result ----------------------------- */
        return Right(result);
      } catch (e) {
        debugPrint(e.toString());
        return Left(ErrorHandler.handle(e).failure);
      }
    } else {
      return Left(DataSource.NO_INTERNET_CONNCETION.getFailure());
    }
  }
}