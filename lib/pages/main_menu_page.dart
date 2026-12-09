import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/keranjang_controller.dart';
import '../controllers/main_menu_controller.dart';
import '../routes.dart';
import '../widgets/nav_drawer.dart';

class MainMenuPage extends StatelessWidget {
  MainMenuPage({super.key});

  final MainMenuController controller = Get.put(MainMenuController());
  final KeranjangController keranjang = Get.find<KeranjangController>();

  /// Ikon keranjang dengan badge jumlah seluruh porsi.
  Widget _ikonKeranjang() {
    return Obx(() {
      final int totalItem = keranjang.totalItem;

      return Stack(
        clipBehavior: Clip.none,
        children: [
          const Icon(Icons.shopping_cart_outlined),
          if (totalItem > 0)
            Positioned(
              right: -6,
              top: -6,
              child: Container(
                padding: const EdgeInsets.all(4),
                constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                decoration: const BoxDecoration(
                  color: Color(0xFFF2B84B),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '$totalItem',
                    style: const TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1F1B16),
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: const Color(0xFFF7F3EC),
        drawer: const NavDrawer(),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1F1B16),
          foregroundColor: Colors.white,
          elevation: 0,
          titleSpacing: 0,
          leading: Builder(
            builder: (context) => IconButton(
              tooltip: 'Menu navigasi',
              icon: const Icon(Icons.more_vert),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          ),
          actions: [
            IconButton(
              tooltip: 'Keranjang belanja',
              icon: _ikonKeranjang(),
              onPressed: () => Get.toNamed(Routes.keranjang),
            ),
            const SizedBox(width: 4),
          ],
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Dapur Nusantara',
                style: TextStyle(fontSize: 12, color: Color(0xFFC9BFB2)),
              ),
              const SizedBox(height: 2),
              Text(
                controller.pageTitle,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        body: IndexedStack(
          index: controller.selectedIndex.value,
          children: controller.listPages,
        ),
      ),
    );
  }
}
