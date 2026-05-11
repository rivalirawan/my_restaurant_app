import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:my_restaurant_app/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('End-to-End Test Aplikasi Restoran', () {
    testWidgets('Memastikan navigasi NavigationBar berjalan dengan benar', (
      WidgetTester tester,
    ) async {
      app.main();

      await tester.pumpAndSettle();

      expect(find.text('Restaurant App'), findsWidgets);

      final settingsTab = find.byIcon(Icons.settings);
      await tester.tap(settingsTab);

      await tester.pumpAndSettle();

      expect(find.text('Tema Gelap'), findsOneWidget);
      expect(find.text('Notifikasi Restoran'), findsOneWidget);
    });
  });
}
