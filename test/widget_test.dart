import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:aplication_flutter_pas/pages/login_page.dart';

/// Smoke test: memastikan halaman login bisa dirender.
void main() {
  testWidgets('Halaman login menampilkan form masuk', (WidgetTester tester) async {
    await tester.pumpWidget(
      GetMaterialApp(home: LoginPage()),
    );

    expect(find.text('Dapur Nusantara'), findsOneWidget);
    expect(find.text('Masuk ke akunmu'), findsOneWidget);
    expect(find.text('Username'), findsWidgets);
    expect(find.text('Password'), findsWidgets);
    expect(find.text('Masuk'), findsOneWidget);

    Get.reset();
  });
}
