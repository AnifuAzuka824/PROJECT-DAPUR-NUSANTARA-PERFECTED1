import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/main_menu_controller.dart';
import '../models/nav_item_model.dart';
import 'drawer_menu_item.dart';

class NavDrawer extends StatelessWidget {
  const NavDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final MainMenuController controller = Get.find<MainMenuController>();
    final double lebar = MediaQuery.of(context).size.width * 0.72;

    return Drawer(
      width: lebar,
      backgroundColor: const Color(0xFF1B1916),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 26, 24, 24),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFE85D3D), Color(0xFFB3261E)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: const Color(0x33FFFFFF),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.restaurant_menu,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Dapur Nusantara',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Kuliner & Liga Inggris',
                    style: TextStyle(color: Color(0xFFFFE4DC), fontSize: 12.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 28),
              child: Text(
                'MENU UTAMA',
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.5,
                  color: Color(0xFF7D7469),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Obx(
              () => Column(
                children: [
                  for (int i = 0; i < controller.listMenu.length; i++)
                    DrawerMenuItem(
                      icon: _ikonMenu(controller, i),
                      label: controller.listMenu[i].label,
                      isActive: controller.selectedIndex.value == i,
                      onTap: () {
                        controller.changedPage(i);
                        Get.back();
                      },
                    ),
                ],
              ),
            ),
            const Spacer(),
            const Divider(height: 1, color: Color(0xFF322E29)),
            const Padding(
              padding: EdgeInsets.fromLTRB(28, 14, 24, 20),
              child: Row(
                children: [
                  Icon(
                    Icons.school_outlined,
                    size: 16,
                    color: Color(0xFF7D7469),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'PAS Genap 2025/2026 - 11 PPLG 1',
                    style: TextStyle(fontSize: 11.5, color: Color(0xFF7D7469)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _ikonMenu(MainMenuController controller, int index) {
    final NavItemModel item = controller.listMenu[index];
    IconData ikon = item.icon;
    if (controller.selectedIndex.value == index) {
      ikon = item.activeIcon;
    }
    return ikon;
  }
}
