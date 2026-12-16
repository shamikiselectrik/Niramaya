import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin notifications =
      FlutterLocalNotificationsPlugin();

  // ============================================================
  // INITIALIZE
  // ============================================================

  static Future<void> initialize() async {
    // Local notifications are supported on Android/iOS, not Flutter Web.
    if (kIsWeb) return;

    tz.initializeTimeZones();

    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings =
        InitializationSettings(
      android: androidSettings,
    );

    await notifications.initialize(
      settings: settings,
    );

    final AndroidFlutterLocalNotificationsPlugin? androidPlugin =
        notifications
            .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.requestNotificationsPermission();
  }

  // ============================================================
  // SCHEDULE MEDICINE REMINDER
  // ============================================================

  static Future<void> scheduleMedicineNotification({
    required String medicineName,
    required int hour,
    required int minute,
  }) async {
    if (kIsWeb) return;

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'medicine_reminder',
      'Medicine Reminders',
      channelDescription:
          'Notifications for medicine reminders',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
    );

    const NotificationDetails details =
        NotificationDetails(
      android: androidDetails,
    );

    final tz.TZDateTime now =
        tz.TZDateTime.now(tz.local);

    tz.TZDateTime scheduledTime =
        tz.TZDateTime(
      tz.local,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );

    if (scheduledTime.isBefore(now)) {
      scheduledTime =
          scheduledTime.add(
        const Duration(days: 1),
      );
    }

    await notifications.zonedSchedule(
      id: DateTime.now()
          .millisecondsSinceEpoch
          .remainder(2147483647),
      title: '💊 Medicine Reminder',
      body: 'It is time to take $medicineName.',
      scheduledDate: scheduledTime,
      notificationDetails: details,
      androidScheduleMode:
          AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  // ============================================================
  // CANCEL ALL
  // ============================================================

  static Future<void> cancelAllNotifications() async {
    if (kIsWeb) return;
    await notifications.cancelAll();
  }
}