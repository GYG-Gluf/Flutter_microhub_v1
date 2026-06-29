import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import '../presentation/resources/color_manager.dart';

class NotificationService {
  @pragma("vm:entry-point")
  static Future<void> initializeService() async {
    // Web uses firebase-messaging-sw.js (service worker) – no local notification library needed.
    if (kIsWeb) return;

    await AwesomeNotifications().initialize(
      null,
      [
        NotificationChannel(
          channelGroupKey: 'high_importance_channel',
          channelKey: 'high_importance_channel',
          channelName: 'إشعارات EasyBook',
          channelDescription: 'إشعارات الحجوزات والمواعيد',
          defaultColor: ColorManager.primary,
          ledColor: Colors.white,
          importance: NotificationImportance.Max,
          channelShowBadge: true,
          onlyAlertOnce: false,
          playSound: true,
          criticalAlerts: true,
        )
      ],
      channelGroups: [
        NotificationChannelGroup(
          channelGroupKey: 'high_importance_channel_group',
          channelGroupName: 'EasyBook',
        )
      ],
    );

    await AwesomeNotifications().isNotificationAllowed().then(
      (isAllowed) async {
        if (!isAllowed) {
          await AwesomeNotifications().requestPermissionToSendNotifications();
        }
      },
    );

    dismiss();

    await AwesomeNotifications().setListeners(
      onActionReceivedMethod: onActionReceivedMethod,
      onNotificationCreatedMethod: onNotificationCreatedMethod,
      onNotificationDisplayedMethod: onNotificationDisplayedMethod,
      onDismissActionReceivedMethod: onDismissActionReceivedMethod,
    );
  }

  @pragma("vm:entry-point")
  static Future<void> onNotificationCreatedMethod(
      ReceivedNotification receivedNotification) async {}

  @pragma("vm:entry-point")
  static Future<void> onNotificationDisplayedMethod(
      ReceivedNotification receivedNotification) async {}

  @pragma("vm:entry-point")
  static Future<void> onDismissActionReceivedMethod(
      ReceivedAction receivedAction) async {}

  @pragma("vm:entry-point")
  static Future<void> onActionReceivedMethod(
      ReceivedAction receivedAction) async {}

  static void dismiss() {
    if (kIsWeb) return;
    AwesomeNotifications().dismissAllNotifications();
  }

  static Future<void> showNotification({
    required final String title,
    required final String body,
    final String? summary,
    required final String groupKey,
    final Map<String, String>? payload,
    final NotificationLayout notificationLayout = NotificationLayout.BigText,
    final NotificationCategory? category,
    final String? bigPicture,
    final List<NotificationActionButton>? actionButtons,
    final bool autoDismissible = true,
  }) async {
    // Web: background handled by service worker, foreground by FCM listener in cubit.
    if (kIsWeb) return;

    await AwesomeNotifications().createNotification(
      actionButtons: actionButtons,
      content: NotificationContent(
        id: -1,
        channelKey: 'high_importance_channel',
        groupKey: groupKey,
        autoDismissible: autoDismissible,
        title: title,
        body: body,
        notificationLayout: notificationLayout,
        summary: summary,
        category: category,
        payload: payload,
        bigPicture: bigPicture,
      ),
    );
  }
}
