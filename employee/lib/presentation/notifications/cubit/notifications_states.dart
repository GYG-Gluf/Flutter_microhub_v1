abstract class NotificationsStates {}

class NotificatiosInitStates extends NotificationsStates {}

/// Emitted on web when a foreground FCM message arrives so the UI can show a banner.
class NotificationReceivedState extends NotificationsStates {
  final String title;
  final String body;
  NotificationReceivedState({required this.title, required this.body});
}