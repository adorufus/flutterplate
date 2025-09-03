import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart' hide Banner;
import 'package:get/get.dart';
import 'package:oneklik/app_controller.dart'; 
import 'package:oneklik/core/app_routes.dart';
import 'package:oneklik/modules/dashboard/views/home/home_view.dart';
import 'package:oneklik/remote/models/banner_response.dart';
import 'package:oneklik/remote/repositories/banner_repository.dart';

class DashboardController extends GetxController {
  final AppController appController = Get.find<AppController>();
  final BannerRepository bannerRepository = Get.find<BannerRepository>();

  // Rx variables
  RxBool isSkipAuth = true.obs;
  RxInt selectedIndex = 0.obs;
  Rxn<BannerResponse> bannerResponse = Rxn<BannerResponse>();
  RxList<Banner> banners = <Banner>[].obs;
  CarouselSliderController bannerSliderController = CarouselSliderController();
  RxInt currentBannerIndex = 0.obs;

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
    isSkipAuth.value = appController.getIsGuest.value;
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

    getBanners();

    super.onInit();
  }

  void getBanners() async {
    final result = await bannerRepository.getBanners();
    result.fold((error) {
      Get.snackbar("Error", error, backgroundColor: Colors.red, colorText: Colors.white);
    }, (data) {
      print("Banner Data: ${data.data.toString()}");
      bannerResponse.value = data;
      banners.value = data.data;
    });
  }
}
