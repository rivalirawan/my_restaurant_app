import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/preferences_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: Consumer<PreferencesProvider>(
        builder: (context, provider, child) {
          return ListView(
            children: [
              SwitchListTile(
                title: const Text('Tema Gelap'),
                subtitle: const Text('Aktifkan mode gelap untuk aplikasi ini'),
                value: provider.isDarkTheme,
                onChanged: (value) {
                  provider.enableDarkTheme(value);
                },
              ),
              SwitchListTile(
                title: const Text('Notifikasi Restoran'),
                subtitle: const Text(
                  'Aktifkan pengingat makan siang (11:00 AM)',
                ),
                value: provider.isDailyReminderActive,
                onChanged: (value) {
                  provider.enableDailyReminder(value);
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
