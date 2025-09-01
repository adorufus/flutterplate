import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oneklik/core/app_routes.dart';
import 'package:oneklik/modules/dashboard/views/home_view.dart';

class DashboardController extends GetxController {
  // Rx variables
  RxBool isSkipAuth = true.obs;
  RxInt selectedIndex = 0.obs;

  // Pages and bottom navbar items (start empty)
  final RxList<Widget> pages = <Widget>[].obs;
  final RxList<BottomNavigationBarItem> bottomNavbarItem =
      <BottomNavigationBarItem>[].obs;

  void onItemTapped(int index) {
    if (index == 1 && isSkipAuth.value) {
      Get.toNamed(AppRoutes.authPath);
      return;
    }

    selectedIndex.value = index;
  }

  @override
  void onInit() {
    final arguments = Get.arguments ?? {};
    isSkipAuth.value = arguments['is_skip_auth'] ?? true;
    print("isSkipAuth: ${isSkipAuth.value}");

    // Always start with at least two items
    pages.add(HomeView());
    pages.add(Center(child: Text('Profile')));

    bottomNavbarItem.addAll([
      BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
    ]);

    // If not skipping auth, insert Search and Notifications between Home and Profile
    if (!isSkipAuth.value) {
      pages.insertAll(1, [
        Center(child: Text('Search')),
        Center(child: Text('Notifications')),
      ]);

      bottomNavbarItem.insertAll(1, [
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications),
          label: 'Notifications',
        ),
      ]);
    }

    super.onInit();
  }
}
