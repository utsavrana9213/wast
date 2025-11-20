import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class DemoPushNotification {
  static final _notifications = FlutterLocalNotificationsPlugin();

  Future<void> initLocalNotification() async {
    const AndroidInitializationSettings android =
    AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iOS =
    DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _notifications.initialize(
      const InitializationSettings(android: android, iOS: iOS),
    );
  }

  Future<void> showSimpleNotification({
    required String title,
    required String body,
    required String payload,
  }) async {
    const AndroidNotificationDetails android = AndroidNotificationDetails(
      'background_channel',
      'Background Notifications',
      importance: Importance.defaultImportance,
      priority: Priority.defaultPriority,
    );

    const DarwinNotificationDetails iOS = DarwinNotificationDetails();

    await _notifications.show(
      0,
      title,
      body,
      const NotificationDetails(android: android, iOS: iOS),
      payload: payload,
    );
  }
}