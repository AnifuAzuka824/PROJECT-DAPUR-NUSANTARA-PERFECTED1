import 'package:get/get.dart';

import 'pages/checkout_page.dart';
import 'pages/feat_page.dart';
import 'pages/home_page.dart';
import 'pages/keranjang_page.dart';
import 'pages/main_menu_page.dart';
import 'pages/profile_page.dart';
import 'pages/splash_page.dart';
import 'pages/transaksi_page.dart';
import 'pages/login_page.dart';

class Routes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String mainMenu = '/main-menu';
  static const String home = '/home';
  static const String feat = '/feat';
  static const String profile = '/profile';
  static const String transaksi = '/transaksi';
  static const String keranjang = '/keranjang';
  static const String checkout = '/checkout';

  static final List<GetPage> pages = [
    GetPage(name: splash, page: () => const SplashPage()),
    GetPage(name: login, page: () => LoginPage()),
    GetPage(name: mainMenu, page: () => MainMenuPage()),
    GetPage(name: home, page: () => HomePage()),
    GetPage(name: feat, page: () => FeatPage()),
    GetPage(name: profile, page: () => const ProfilePage()),
    GetPage(name: transaksi, page: () => TransaksiPage()),
    GetPage(name: keranjang, page: () => KeranjangPage()),
    GetPage(name: checkout, page: () => CheckoutPage()),
  ];
}
