import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/di.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'app/bloc_observser.dart';
import 'app/my_app.dart';
import 'firebase_options.dart';
import 'presentation/resources/language_manager.dart';
import 'presentation/resources/pdf_generator.dart';
import 'presentation/resources/popups_manager.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  PopupsManager.init();
  AppPdfGenerator.init();
  Bloc.observer = MyBlocObserver();

  await Future.wait(
    [
      Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform),
      EasyLocalization.ensureInitialized(),
      initAppModule(),
    ],
  );

  await FirebaseAppCheck.instance.activate();

  /* -------------------------------------------------------------------------- */
  /*                          Firebase Crashes Recorder                         */
  /* -------------------------------------------------------------------------- */
  // FlutterError.onError = (errorDetails) {
  //   FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  // };
  // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
  // PlatformDispatcher.instance.onError = (error, stack) {
  //   FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
  //   return true;
  // };
  // FirebaseMessaging.instance.requestPermission();

  runApp(
    EasyLocalization(
      supportedLocales: const [ENGLISH_LOCALE, ARABIC_LOCALE],
      path: ASSET_PATH_LOCALIZATIONS,
      child: MyApp(),
    ),
  );
}
