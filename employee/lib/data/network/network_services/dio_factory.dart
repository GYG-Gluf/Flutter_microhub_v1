// ignore_for_file: constant_identifier_names

// import 'package:dio/browser.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../../app/app_preferences.dart';
import '../../../app/constants.dart';

const String APPLICATION_JSON = "application/json";
const String CONTENT_TYPE = "content-type";
const String ACCEPT = "accept";
const String AUTHORIZATION = "authorization";
const String DEFAULT_LANGUAGE = "language";

class DioFactory {
  final AppPreferences _appPreferences;
  late Dio dio;

  DioFactory(this._appPreferences) {
    dio = Dio();

    String language = _appPreferences.getLanguage();
    String token = _appPreferences.token;

    Map<String, String> headers = {
      CONTENT_TYPE: APPLICATION_JSON,
      ACCEPT: APPLICATION_JSON,
      DEFAULT_LANGUAGE: language,
      AUTHORIZATION: "Bearer $token",
    };
    String baseUrl = dotenv.get('BASE_URL'); // Provide a fallback value

    dio.options = BaseOptions(
      baseUrl: baseUrl,
      headers: headers,
      sendTimeout: const Duration(seconds: Constants.apiTimeOut),
      receiveTimeout: const Duration(seconds: Constants.apiTimeOut),
    );

    // if (!kReleaseMode) {
    dio.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
      ),
    );
    // }
  }
}
