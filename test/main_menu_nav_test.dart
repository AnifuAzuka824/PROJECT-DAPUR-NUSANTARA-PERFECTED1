import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

import 'package:aplication_flutter_pas/controllers/keranjang_controller.dart';
import 'package:aplication_flutter_pas/controllers/main_menu_controller.dart';

/// Tes logika navigasi menu utama (Home, Feat, Profile).
void main() {
  setUp(() {
    Get.reset();
    // HomeController memakai keranjang, jadi wajib didaftarkan dulu
    // (sama seperti yang dilakukan main.dart).
    Get.put(KeranjangController(), permanent: true);
  });

  test('Halaman awal adalah Home', () {
    final MainMenuController controller = MainMenuController();

    expect(controller.selectedIndex.value, 0);
    expect(controller.pageTitle, 'Home');
  });

  test('changedPage mengubah halaman aktif dan judulnya', () {
    final MainMenuController controller = MainMenuController();

    controller.changedPage(1);
    expect(controller.selectedIndex.value, 1);
    expect(controller.pageTitle, 'Feat');

    controller.changedPage(2);
    expect(controller.selectedIndex.value, 2);
    expect(controller.pageTitle, 'Profile');
  });

  test('Jumlah halaman sesuai jumlah menu navigasi', () {
    final MainMenuController controller = MainMenuController();

    expect(controller.listMenu.length, 3);
    expect(controller.listPages.length, 3);
    expect(controller.listMenu[0].label, 'Home');
    expect(controller.listMenu[1].label, 'Feat');
    expect(controller.listMenu[2].label, 'Profile');
  });
}
