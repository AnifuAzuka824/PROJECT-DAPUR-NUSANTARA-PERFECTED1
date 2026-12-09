import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes.dart';
import '../utils/session_manager.dart';

/// Splash screen: halaman pertama yang dibuka.
///
/// Setelah beberapa detik, dicek status login lewat Shared Preferences:
/// - token tersedia  -> langsung ke halaman utama (MainMenuPage)
/// - token kosong    -> diarahkan ke halaman login
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _mulaiAplikasi();
  }

  Future<void> _mulaiAplikasi() async {
    // Beri jeda agar splash screen terlihat sebentar.
    await Future<void>.delayed(const Duration(seconds: 3));

    final bool sudahLogin = await SessionManager.sudahLogin();

    if (!mounted) return;
    Get.offAllNamed(sudahLogin ? Routes.mainMenu : Routes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1F1B16), Color(0xFFE85D3D)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0x33FFFFFF),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFF2B84B),
                    width: 3,
                  ),
                ),
                child: const Icon(
                  Icons.restaurant_menu,
                  size: 56,
                  color: Color(0xFFF2B84B),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Dapur Nusantara',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Nikmati hidangan nusantara favoritmu',
                style: TextStyle(color: Color(0xFFCFC5B8), fontSize: 13),
              ),
              const SizedBox(height: 40),
              const CircularProgressIndicator(color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
