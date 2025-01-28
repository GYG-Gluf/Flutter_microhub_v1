import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/constants.dart';
import 'package:easybook/app/di.dart';
import 'package:easybook/presentation/resources/constants_manager.dart';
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

  // Load environment variables
  await dotenv.load(fileName: "assets/.env.production");

  // Set up Bloc observer
  Bloc.observer = MyBlocObserver();

  // Get the flavor (could be passed as an environment variable)
  const flavor = String.fromEnvironment('FLAVOR', defaultValue: 'production');
  Constants.currentFlavor = flavor;

  // Initialize Firebase based on the flavor
  await initializeFirebase(flavor);

  // Ensure localization and app modules are initialized
  await Future.wait(
    [
      EasyLocalization.ensureInitialized(),
      initAppModule(),
    ],
  );

  // Activate Firebase App Check
  await FirebaseAppCheck.instance.activate(
    webProvider:
        ReCaptchaV3Provider('recaptcha-v3-site-key'), // Optional for web
    androidProvider:
        AndroidProvider.debug, // Use debug provider for development
    appleProvider: AppleProvider.appAttest, // Use App Attest for production
  );

  // Set up Crashlytics error handling
  setupCrashlytics();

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
 

// Crashlytics setup for error logging
void setupCrashlytics() {
  // Handle Flutter framework errors
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };

  // Handle uncaught errors
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
}
