import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/constants/diklat_type.dart';
import 'package:oneklik/constants/oneklik_colors.dart';
import 'package:oneklik/core/app_routes.dart';
import 'package:oneklik/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:oneklik/modules/dashboard/widgets/berita_terkini_widget.dart';
import 'package:oneklik/modules/dashboard/widgets/galeri_foto_widget.dart';
import 'package:oneklik/modules/dashboard/widgets/program_berlangsung_widget.dart';
import 'package:oneklik/modules/dashboard/widgets/program_terkini_widget.dart';

class HomeView extends GetView<DashboardController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          top: false,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Container(
                  color: OneclickColors.darkRed,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: SafeArea(
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            backgroundImage: AssetImage(
                              'assets/images/logo/badiklat.png',
                            ),
                          ),
                          SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Selamat Pagi',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                'Supriman Rahmat',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          Icon(Icons.notifications_none, color: Colors.white),
                        ],
                      ),
                    ),
                  ),
                ),
                // Background header
                Container(
                  height: 300.h,
                  decoration: BoxDecoration(color: OneclickColors.darkRed),
                  child: Column(
                    children: [
                      // SizedBox(height: 48),
                      // Carousel
                      SizedBox(
                        height: 250.h,
                        width: ScreenUtil().screenWidth,
                        child: CarouselSlider(
                          items: [
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 4.w),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: Image.asset(
                                  'assets/images/banner/banner1.jpg',
                                  width: ScreenUtil().screenWidth,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 4.w),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: Image.asset(
                                  'assets/images/banner/banner2.jpg',
                                  width: ScreenUtil().screenWidth,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 4.w),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12.r),
                                child: Image.asset(
                                  'assets/images/banner/banner3.jpg',
                                  width: ScreenUtil().screenWidth,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ],
                          options: CarouselOptions(
                            autoPlay: true,
                            aspectRatio: 16 / 9,
                            autoPlayInterval: Duration(
                              milliseconds:
                                  controller
                                      .bannerResponse
                                      .value
                                      ?.data
                                      .first
                                      .displayDuration ??
                                  0,
                            ),
                            enableInfiniteScroll: true,
                            onPageChanged: (index, reason) {
                              controller.currentBannerIndex.value = index;
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: controller.banners.asMap().entries.map((
                          entry,
                        ) {
                          return GestureDetector(
                            onTap: () => controller.bannerSliderController
                                .animateToPage(entry.key),
                            child: Container(
                              width: 12.0,
                              height: 12.0,
                              margin: EdgeInsets.symmetric(
                                vertical: 8.0,
                                horizontal: 4.0,
                              ),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color:
                                    (Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Colors.black
                                            : Colors.white)
                                        .withOpacity(
                                          controller.currentBannerIndex.value ==
                                                  entry.key
                                              ? 0.9
                                              : 0.4,
                                        ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                // Categories
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 30.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _CategoryItem(
                        'assets/images/matra/bela-negara.png',
                        'Pusdiklat\nBela Negara',
                        diklatType: DiklatType.belaNegara,
                      ),
                      _CategoryItem(
                        'assets/images/matra/manajemen-pertahanan.png',
                        'Pusdiklat\nManajemen\nPertahanan',
                        diklatType: DiklatType.manajemenPertahanan,
                      ),
                      _CategoryItem(
                        'assets/images/matra/bahasa.png',
                        'Pusdiklat\nBahasa',
                        diklatType: DiklatType.bahasa,
                      ),
                      _CategoryItem(
                        'assets/images/matra/tekfunghan.png',
                        'Pusdiklat\nTekfunghan',
                        diklatType: DiklatType.tekfunghan,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24),
                if (!controller.isSkipAuth.value) ProgramBerlangsungWidget(),
                SizedBox(height: 24),
                ProgramTerkiniWidget(),
                SizedBox(height: 24),
                BeritaTerkiniWidget(),
                SizedBox(height: 24),
                GaleriFotoWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final String image;
  final String label;
  final DiklatType? diklatType;

  const _CategoryItem(this.image, this.label, {this.diklatType});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        switch (diklatType) {
          case null:
          case DiklatType.belaNegara:
            Get.toNamed(
              AppRoutes.pusdiklatHomePath,
              arguments: {"pageTitle": 'Bela Negara', "image": image},
            );
          case DiklatType.manajemenPertahanan:
            Get.toNamed(
              AppRoutes.pusdiklatHomePath,
              arguments: {"pageTitle": 'Manajemen Pertahanan', "image": image},
            );
          case DiklatType.bahasa:
            Get.toNamed(
              AppRoutes.pusdiklatHomePath,
              arguments: {"pageTitle": 'Bahasa', "image": image},
            );
          case DiklatType.tekfunghan:
            Get.toNamed(
              AppRoutes.pusdiklatHomePath,
              arguments: {"pageTitle": 'Tekfunghan', "image": image},
            );
        }
      },
      child: Column(
        children: [
          CircleAvatar(radius: 28, backgroundImage: AssetImage(image)),
          SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
