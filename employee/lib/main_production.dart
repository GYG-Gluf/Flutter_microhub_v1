import 'dart:developer';
import 'dart:io' show Platform;

import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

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

  await dotenv.load(fileName: "assets/.env.production");

  Bloc.observer = MyBlocObserver();

  const flavor = String.fromEnvironment('FLAVOR', defaultValue: 'production');
  Constants.currentFlavor = flavor;

  await initializeFirebase(flavor);

  await Future.wait(
    [
      EasyLocalization.ensureInitialized(),
      initAppModule(),
    ],
  );

  if (!kIsWeb && Platform.isWindows) {
    log("Skipping Firebase App Check and Crashlytics on Windows.");
  } else {
    await FirebaseAppCheck.instance.activate(
      webProvider: ReCaptchaV3Provider('recaptcha-v3-site-key'),
      androidProvider: AndroidProvider.debug,
      appleProvider: AppleProvider.appAttest,
    );
    setupCrashlytics();
  }

  runApp(
    EasyLocalization(
      supportedLocales: const [ENGLISH_LOCALE, ARABIC_LOCALE],
      path: ASSET_PATH_LOCALIZATIONS,
      child: MyApp(),
    ),
  );
}

Future<void> initializeFirebase(String flavor) async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    log("Firebase initialized successfully for $flavor flavor.");
  } catch (e) {
    log("Error initializing Firebase for $flavor flavor: $e");
  }
}

void setupCrashlytics() {
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
}