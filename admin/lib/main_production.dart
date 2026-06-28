import 'dart:developer';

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

  // Initialize services
  PopupsManager.init();
  AppPdfGenerator.init();

  // Load the .env.staging file or the correct env file for the build
  await dotenv.load(fileName: "assets/.env.staging");

  // Debug: Print the BASE_URL to ensure environment is loaded correctly
  debugPrint("BASE_URL: ${dotenv.env['BASE_URL']}");

  // Initialize BLoC observer
  Bloc.observer = MyBlocObserver();

  // Fetch flavor from Dart environment variables
  const flavor = String.fromEnvironment('FLAVOR', defaultValue: 'staging');
  Constants.currentFlavor = flavor;

  // Initialize Firebase based on the flavor (production, staging, or development)
  await initializeFirebase(flavor);

  // Wait for localization and app module initialization
  await Future.wait(
    [
      EasyLocalization.ensureInitialized(),
      initAppModule(),
    ],
  );

  // Activate Firebase App Check
  await activateFirebaseAppCheck();

  // Set up Crashlytics error handling ONLY for Android and iOS
  if (!kIsWeb && (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS)) {
    setupCrashlytics();
  }

  // Start the app with localization
  runApp(
    EasyLocalization(
      supportedLocales: const [ENGLISH_LOCALE, ARABIC_LOCALE],
      path: ASSET_PATH_LOCALIZATIONS,
      child: MyApp(),
    ),
  );
}

// Firebase Initialization based on the flavor
Future<void> initializeFirebase(String flavor) async {
  try {
    // Initialize Firebase with the default app name
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    log("Firebase initialized successfully for $flavor flavor.");
  } catch (e) {
    log("Error initializing Firebase for $flavor flavor: $e");
    // Handle errors here (maybe show an error dialog or fallback)
  }
}

Future<void> activateFirebaseAppCheck() async {
  if (kIsWeb ||
      defaultTargetPlatform == TargetPlatform.android ||
      defaultTargetPlatform == TargetPlatform.iOS ||
      defaultTargetPlatform == TargetPlatform.macOS) {
    await FirebaseAppCheck.instance.activate(
      webProvider: ReCaptchaV3Provider('recaptcha-v3-site-key'),
      androidProvider: AndroidProvider.debug,
      appleProvider: AppleProvider.appAttest,
    );
  }
}

// Firebase Crashlytics setup for error reporting
void setupCrashlytics() {
  // Handle Flutter framework errors
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };

  // Handle uncaught asynchronous errors
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
}