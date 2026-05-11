import 'package:flutter/material.dart';
import 'package:my_restaurant_app/utils/date_time_helper.dart';
import 'package:workmanager/workmanager.dart';

import '../data/preferences/preferences_helper.dart';

class PreferencesProvider extends ChangeNotifier {
  PreferencesHelper preferencesHelper;

  PreferencesProvider({required this.preferencesHelper}) {
    _getPreferences();
  }

  bool _isDarkTheme = false;
  bool get isDarkTheme => _isDarkTheme;

  bool _isDailyReminderActive = false;
  bool get isDailyReminderActive => _isDailyReminderActive;

  void _getPreferences() async {
    _isDarkTheme = await preferencesHelper.isDarkTheme;
    _isDailyReminderActive = await preferencesHelper.isDailyReminderActive;
    notifyListeners();
  }

  void enableDarkTheme(bool value) {
    preferencesHelper.setDarkTheme(value);
    _getPreferences();
  }

  void enableDailyReminder(bool value) {
    preferencesHelper.setDailyReminder(value);
    _getPreferences();

    if (value) {
      Workmanager().registerPeriodicTask(
        "1",
        "dailyReminderTask",
        initialDelay: DateTimeHelper.getDurationUntilNext11AM(),
        frequency: const Duration(hours: 24),
        existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
      );
    } else {
      Workmanager().cancelByUniqueName("1");
    }
  }
}
