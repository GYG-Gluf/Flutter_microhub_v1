// ignore_for_file: constant_identifier_names, non_constant_identifier_names
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../app/constants.dart';
import '../../../presentation/resources/strings_manager.dart';
import 'failure.dart';

class ErrorHandler {
  late Failure failure;
  ErrorHandler.handle(dynamic exception) {
    if (exception is DioException) {
      failure = _handleError(exception);
    } else {
      failure = DataSource.DEFAULT.getFailure();
    }
  }
}

_handleError(DioException exception) {
  try {
    dynamic statusMessage = exception.response?.data['message'];

    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
        return DataSource.CONNECT_TIMEOUT.getFailure();
      case DioExceptionType.sendTimeout:
        return DataSource.SEND_TIMEOUT.getFailure();
      case DioExceptionType.receiveTimeout:
        return DataSource.RECEIVE_TIMEOUT.getFailure();
      case DioExceptionType.badCertificate:
        return DataSource.BAD_REQUEST.getFailure();

      case DioExceptionType.badResponse:
        if (statusMessage == null) return DataSource.DEFAULT.getFailure();

        return Failure(
          exception.response?.statusCode ?? 0,
          statusMessage ?? Constants.empty,
        );

      case DioExceptionType.cancel:
        return DataSource.CANCEL.getFailure();
      case DioExceptionType.connectionError:
        return DataSource.NO_INTERNET_CONNCETION.getFailure();
      case DioExceptionType.unknown:
        return DataSource.DEFAULT.getFailure();
    }
  } catch (e) {
    return DataSource.DEFAULT.getFailure();
  }
}

enum DataSource {
  SUUCCESS,
  NO_CONTENT,
  BAD_REQUEST,
  FORBIDDEN,
  UNAUTHORISED,
  NOT_FOUND,
  INTERNAL_SERVER_ERROR,
  CONNECT_TIMEOUT,
  CANCEL,
  RECEIVE_TIMEOUT,
  SEND_TIMEOUT,
  CACHE_ERROR,
  NO_INTERNET_CONNCETION,
  DEFAULT
}

extension DataSourceExtension on DataSource {
  Failure getFailure() {
    switch (this) {
      case DataSource.SUUCCESS:
        return Failure(ResponseCode.SUUCCESS, ResponseMessage.SUCCESS);
      case DataSource.NO_CONTENT:
        return Failure(ResponseCode.NO_CONTENT, ResponseMessage.NO_CONTENT);
      case DataSource.BAD_REQUEST:
        return Failure(ResponseCode.BAD_REQUEST, ResponseMessage.BAD_REQUEST);
      case DataSource.FORBIDDEN:
        return Failure(ResponseCode.FORBIDDEN, ResponseMessage.FORBIDDEN);
      case DataSource.UNAUTHORISED:
        return Failure(ResponseCode.UNAUTHORISED, ResponseMessage.UNAUTHORISED);
      case DataSource.NOT_FOUND:
        return Failure(ResponseCode.NOT_FOUND, ResponseMessage.NOT_FOUND);
      case DataSource.INTERNAL_SERVER_ERROR:
        return Failure(ResponseCode.INTERNAL_SERVER_ERROR,
            ResponseMessage.INTERNAL_SERVER_ERROR);
      case DataSource.CONNECT_TIMEOUT:
        return Failure(
            ResponseCode.CONNECT_TIMEOUT, ResponseMessage.CONNECT_TIMEOUT);
      case DataSource.CANCEL:
        return Failure(ResponseCode.CANCEL, ResponseMessage.CANCEL);
      case DataSource.RECEIVE_TIMEOUT:
        return Failure(
            ResponseCode.RECEIVE_TIMEOUT, ResponseMessage.RECIEVE_TIMEOUT);
      case DataSource.SEND_TIMEOUT:
        return Failure(ResponseCode.SEND_TIMEOUT, ResponseMessage.SEND_TIMEOUT);
      case DataSource.CACHE_ERROR:
        return Failure(ResponseCode.CACHE_ERROR, ResponseMessage.CACHE_ERROR);
      case DataSource.NO_INTERNET_CONNCETION:
        return Failure(ResponseCode.NO_INTERNET_CONNCETION,
            ResponseMessage.NO_INTERNET_CONNECTION);
      case DataSource.DEFAULT:
        return Failure(ResponseCode.DEFAULT, ResponseMessage.DEFAULT);
    }
  }
}

class ResponseCode {
  static const int SUUCCESS = 200;
  static const int NO_CONTENT = 201;
  static const int BAD_REQUEST = 400;
  static const int FORBIDDEN = 403;
  static const int UNAUTHORISED = 401;
  static const int NOT_FOUND = 404;
  static const int INTERNAL_SERVER_ERROR = 200;

  //LOCAL STATUS CODE

  static const int CONNECT_TIMEOUT = -1;
  static const int CANCEL = -2;
  static const int RECEIVE_TIMEOUT = -3;
  static const int SEND_TIMEOUT = -4;
  static const int CACHE_ERROR = -5;
  static const int NO_INTERNET_CONNCETION = -6;
  static const int DEFAULT = -7;
}

class ResponseMessage {
  static String get SUCCESS => AppStrings.defaultError.tr();
  static String get NO_CONTENT => AppStrings.defaultError.tr();
  static String get BAD_REQUEST => AppStrings.defaultError.tr();
  static String get UNAUTHORISED => AppStrings.unauthorizedError.tr();
  static String get FORBIDDEN => AppStrings.defaultError.tr();
  static String get INTERNAL_SERVER_ERROR =>
      AppStrings.internalServerError.tr();
  static String get NOT_FOUND => AppStrings.defaultError.tr();

  // local status code
  static String get CONNECT_TIMEOUT => AppStrings.timeoutError.tr();
  static String get CANCEL => AppStrings.timeoutError.tr();
  static String get RECIEVE_TIMEOUT => AppStrings.timeoutError.tr();
  static String get SEND_TIMEOUT => AppStrings.timeoutError.tr();
  static String get CACHE_ERROR => AppStrings.cacheError.tr();
  static String get NO_INTERNET_CONNECTION => AppStrings.noInternetError.tr();
  static String get DEFAULT => AppStrings.defaultError.tr();
}
