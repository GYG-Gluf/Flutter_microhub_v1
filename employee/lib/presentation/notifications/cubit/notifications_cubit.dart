import 'dart:async';
import 'dart:io' show Platform;

import 'package:dio/dio.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../app/constants.dart';
import '../../../app/di.dart';
import '../../../app/notifications_service.dart';
import '../../../data/network/network_services/dio_factory.dart';
import '../../../firebase_options.dart';
import 'notifications_states.dart';

class NotificationsCubit extends Cubit<NotificationsStates> {
  NotificationsCubit() : super(NotificatiosInitStates());

  static NotificationsCubit get(context) => BlocProvider.of(context);

  StreamSubscription? onNotificationListener;
  StreamSubscription? onNotificationOpenAppListener;

  Future<void> initNotifications() async {
    if (Constants.token.isEmpty) return;

    // Request OS permission on all platforms
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Initialize local notification display (skip on web – handled by service worker)
    if (!kIsWeb) {
      await NotificationService.initializeService();
    }

    // Register FCM token for ALL platforms (mobile, web, desktop)
    await _registerToken();

    // Background handler: mobile & macOS only
    // Web background is handled by firebase-messaging-sw.js service worker.
    // Windows FCM background push is not supported by Firebase SDK.
    final bool isMobileLike = !kIsWeb && !_isWindows;
    if (isMobileLike) {
      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    }

    // Handle tap when app opens from a notification
    onNotificationOpenAppListener =
        FirebaseMessaging.onMessageOpenedApp.listen((_) {});

    // Handle foreground messages on all platforms
    onNotificationListener = FirebaseMessaging.onMessage.listen((message) {
      final String title = message.notification?.title ??
          _arabicTitle(message.data['type'] as String?) ??
          'إشعار جديد';
      final String body = message.notification?.body ??
          (message.data['body'] as String?) ??
          '';

      // Web foreground: emit state so the UI layer can show an in-app banner
      if (kIsWeb) {
        emit(NotificationReceivedState(title: title, body: body));
        return;
      }

      NotificationService.showNotification(
        title: title,
        body: body,
        groupKey: 'groupKey',
      );
    });
  }

  // ── helpers ──────────────────────────────────────────────────────────────

  bool get _isWindows => !kIsWeb && Platform.isWindows;

  Future<void> _registerToken() async {
    try {
      final String? token = await FirebaseMessaging.instance.getToken();
      if (token != null) _saveToken(token);
    } catch (_) {}
    FirebaseMessaging.instance.onTokenRefresh.listen(_saveToken);
  }

  void _saveToken(String token) {
    instance<DioFactory>().dio.post(
      '${Constants.baseUrl}notification/save',
      options: Options(
        headers: {AUTHORIZATION: 'Bearer ${Constants.token}'},
      ),
      data: {'token': token},
    );
  }

  /// Maps the backend's notification `type` field to an Arabic title as fallback
  /// when the backend sends a data-only message without a notification block.
  String? _arabicTitle(String? type) => switch (type) {
        'new_booking' => 'حجز جديد',
        'booking_completed' || 'completed' => 'تم تنفيذ الحجز',
        'booking_canceled' || 'canceled' => 'تم إلغاء الحجز',
        'client_arrived' || 'working' => 'العميلة وصلت للأرتيست',
        _ => null,
      };
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseAppCheck.instance.activate();
}
