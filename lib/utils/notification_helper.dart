import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../data/models/restaurant.dart';

class NotificationHelper {
  static NotificationHelper? _instance;

  NotificationHelper._internal() {
    _instance = this;
  }

  factory NotificationHelper() => _instance ?? NotificationHelper._internal();

  Future<void> initNotifications(
    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin,
  ) async {
    var initializationSettingsAndroid = const AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    var initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
    );

    await flutterLocalNotificationsPlugin.initialize(
      settings: initializationSettings,
    );
  }

  Future<void> showNotification(
    FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin,
    Restaurant restaurant,
  ) async {
    var channelId = "1";
    var channelName = "channel_01";
    var channelDescription = "Rekomendasi Restoran";

    var androidPlatformChannelSpecifics = AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
      styleInformation: const DefaultStyleInformation(true, true),
    );

    var platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
    );

    var titleNotification = "<b>Waktunya Makan Siang!</b>";
    var bodyNotification =
        "Coba cek restoran ${restaurant.name} di ${restaurant.city}. Rating: ${restaurant.rating} ⭐";

    await flutterLocalNotificationsPlugin.show(
      id: 0,
      title: titleNotification,
      body: bodyNotification,
      notificationDetails: platformChannelSpecifics,
      payload: 'plain notification',
    );
  }
}
