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

  // Initialize popups and PDF generator
  PopupsManager.init();
  AppPdfGenerator.init();

  // Load environment file based on flavor (development, staging, production)
  const flavor = String.fromEnvironment('FLAVOR', defaultValue: 'development');
  Constants.currentFlavor = flavor;

  await dotenv.load(fileName: 'assets/.env.$flavor');
  
  // Initialize BLoC observer for debugging state changes
  Bloc.observer = MyBlocObserver();

  // Initialize Firebase based on the flavor
  await initializeFirebase(flavor);

  // Wait for the app to initialize localization and other services
  await Future.wait([
    EasyLocalization.ensureInitialized(),
    initAppModule(),
  ]);
  

  // Activate Firebase App Check ONLY if it's not running on Windows
  if (kIsWeb || defaultTargetPlatform != TargetPlatform.windows) {
    await FirebaseAppCheck.instance.activate(
      webProvider:
          ReCaptchaV3Provider('recaptcha-v3-site-key'), // Optional for web
      androidProvider:
          AndroidProvider.debug, // Use debug provider for development
      appleProvider: AppleProvider.appAttest, // Use App Attest for production
    );
  }

  // Set up Crashlytics error handling ONLY for Android and iOS
  // لأن الـ Crashlytics بيعمل كراش لو اشتغل على الويندوز أو الويب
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

// Firebase Crashlytics setup for error reporting
void setupCrashlytics() {
  // Flutter framework error handling
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };

  // Uncaught asynchronous errors
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
}