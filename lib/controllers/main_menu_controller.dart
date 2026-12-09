import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/nav_item_model.dart';
import '../pages/feat_page.dart';
import '../pages/home_page.dart';
import '../pages/profile_page.dart';

class MainMenuController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  final List<NavItemModel> listMenu = const [
    NavItemModel(
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
    ),
    NavItemModel(
      label: 'Feat',
      icon: Icons.emoji_events_outlined,
      activeIcon: Icons.emoji_events,
    ),
    NavItemModel(
      label: 'Profile',
      icon: Icons.person_outline,
      activeIcon: Icons.person,
    ),
  ];

  final List<Widget> listPages = [HomePage(), FeatPage(), const ProfilePage()];

  String get pageTitle => listMenu[selectedIndex.value].label;

  void changedPage(int index) {
    selectedIndex.value = index;
  }
}
