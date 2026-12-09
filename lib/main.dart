import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/keranjang_controller.dart';
import 'routes.dart';

void main() {
  // Keranjang belanja didaftarkan secara permanen karena
  // isinya harus tetap ada saat berpindah halaman
  // (Home -> Transaksi -> Keranjang).
  Get.put(KeranjangController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Dapur Nusantara',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE85D3D)),
        scaffoldBackgroundColor: const Color(0xFFF7F3EC),
        useMaterial3: true,
      ),
      // Aplikasi dibuka dari splash screen: cek status login via
      // Shared Preferences, lalu arahkan ke halaman utama atau login.
      initialRoute: Routes.splash,
      getPages: Routes.pages,
    );
  }
}
