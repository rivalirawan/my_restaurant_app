import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import '../data/api/api_service.dart';
import 'notification_helper.dart';

class BackgroundService {
  static BackgroundService? _instance;

  BackgroundService._internal() {
    _instance = this;
  }

  factory BackgroundService() => _instance ?? BackgroundService._internal();

  static Future<void> callback() async {
    // Untuk tanda di Debug Console
    final NotificationHelper notificationHelper = NotificationHelper();
    final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
        FlutterLocalNotificationsPlugin();

    try {
      final apiService = ApiService();
      final restaurants = await apiService.getList();

      final random = Random();
      final randomRestaurant = restaurants[random.nextInt(restaurants.length)];

      await notificationHelper.showNotification(
        flutterLocalNotificationsPlugin,
        randomRestaurant,
      );
    } catch (e) {
      debugPrint('Gagal menjalankan background service: $e');
    }
  }
}
