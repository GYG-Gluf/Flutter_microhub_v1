import 'dart:async';

import 'package:dio/dio.dart';
import 'package:easybook/app/app_preferences.dart';
import 'package:easybook/app/extensions.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../app/constants.dart';
import '../../../app/di.dart';
import '../../../app/notifications_service.dart';
import '../../../data/network/network_services/dio_factory.dart';
import '../../../firebase_options.dart';
import 'notifications_states.dart';

class NotificationsCubit extends Cubit<NotificationsStates> {
  NotificationsCubit() : super(NotificatiosInitStates());
  static NotificationsCubit get(context) => BlocProvider.of(context);
  /* -------------------------------------------------------------------------- */
  /*                          Initialize Notifications                          */
  /* -------------------------------------------------------------------------- */
  StreamSubscription? onNotificationListener;
  StreamSubscription? onNotificationOpenAppListener;
  initNotifications() async {
    final isGranted = await Permission.notification.isGranted;

    if (!isGranted) return;

    FirebaseMessaging.instance.requestPermission().then(
      (_) async {
        await NotificationService.initializeService();

        if (Constants.token.isNotEmpty) {
          FirebaseMessaging.instance.getToken().then(
            (token) {
              if (token == null) return;
              instance<DioFactory>()
                  .dio
                  .post("${Constants.baseUrl}notification/save",
                      options: Options(
                        headers: {
                          AUTHORIZATION: "Bearer ${Constants.token}",
                        },
                      ),
                      data: {
                    "token": token,
                  });
            },
          );
          
        }
        // await NotificationService.initializeService();
        /* --------------------------- Handle Backgrounds --------------------------- */
        FirebaseMessaging.onBackgroundMessage(
            _firebaseMessagingBackgroundHandler);

        /* ---------------------- On Open App from Notification --------------------- */
        onNotificationOpenAppListener =
            FirebaseMessaging.onMessageOpenedApp.listen(
          (message) async {},
        );

        /* --------------------------- On Receive Message --------------------------- */
        onNotificationListener = FirebaseMessaging.onMessage.listen(
          (message) {
            NotificationService.showNotification(
              title: (message.notification?.title).orEmpty(),
              body: (message.notification?.body).orEmpty(),
              groupKey: "groupKey",
            );
          },
        );
      },
    );
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseAppCheck.instance.activate();
}
