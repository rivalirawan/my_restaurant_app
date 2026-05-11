import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_restaurant_app/widgets/custom_error_widget.dart';

void main() {
  testWidgets(
    'Memastikan CustomErrorWidget menampilkan teks dan ikon dengan benar',
    (WidgetTester tester) async {
      const testMessage = 'Koneksi Terputus';
      const testIcon = Icons.wifi_off;

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomErrorWidget(message: testMessage, icon: testIcon),
          ),
        ),
      );

      expect(find.text(testMessage), findsOneWidget);
      expect(find.byIcon(testIcon), findsOneWidget);
    },
  );
}
