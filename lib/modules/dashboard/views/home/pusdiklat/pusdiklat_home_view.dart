import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/constants/oneklik_colors.dart';
import 'package:oneklik/core/app_routes.dart';
import 'package:oneklik/modules/dashboard/controllers/pusdiklat_home_controller.dart';
import 'package:oneklik/modules/dashboard/widgets/auto_scrolling_widget.dart';
import 'package:oneklik/modules/dashboard/widgets/program_terkini_widget.dart';
import 'package:oneklik/modules/dashboard/widgets/berita_terkini_widget.dart';
import 'package:oneklik/modules/dashboard/widgets/galeri_foto_widget.dart';

class PusdiklatHomeView extends GetView<PusdiklatHomeController> {
  const PusdiklatHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Pusdiklat'),
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Section
              _buildProfileSection(),

              // Navigation Tabs
              _buildNavigationTabs(),

              SizedBox(height: 20.h),

              // Program Pusdiklat Section
              ProgramTerkiniWidget(
                title: 'Program Pusdiklat',
                showChipSelector: false,
              ),

              SizedBox(height: 24.h),

              // Berita Pusdiklat Section
              BeritaTerkiniWidget(title: 'Berita Pusdiklat'),

              SizedBox(height: 24.h),

              // Galeri Foto Pusdiklat Section
              GaleriFotoWidget(title: 'Galeri Foto Pusdiklat'),

              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileSection() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo and Title Row
          Row(
            children: [
              // Logo
              CircleAvatar(
                backgroundImage: AssetImage(controller.image.value),
                radius: 60.r,
              ),
              SizedBox(width: 12.w),
              // Title and Description
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pusdiklat ${controller.pageTitle.value}',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      'Lorem ipsum dolor sit amet consectetur. Dui quis sit leo lectus. Rutrum in natoque congue vitae eu rhoncus. Morbi id maecenas urna dignissim tincidunt....',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey[600],
                        height: 1.4,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 16.h),

          // Share and Social Media Row
          Row(
            children: [
              // Share Button
              Row(
                children: [
                  Icon(Icons.share, size: 16.sp, color: Colors.grey[600]),
                  SizedBox(width: 4.w),
                  Text(
                    'Bagikan',
                    style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
                  ),
                ],
              ),

              SizedBox(width: 22.w),

              // Social Media Icons
              Row(
                children: [
                  Container(
                    width: 32.w,
                    height: 32.w,
                    decoration: BoxDecoration(
                      color: Color(0xFF1877F2), // Facebook blue
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Center(
                      child: Text(
                        'f',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Container(
                    width: 32.w,
                    height: 32.w,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFE4405F), // Instagram pink
                          Color(0xFFF77737), // Instagram orange
                          Color(0xFFFCAF45), // Instagram yellow
                        ],
                      ),
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.camera_alt,
                        size: 16.sp,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Container(
                    width: 32.w,
                    height: 32.w,
                    decoration: BoxDecoration(
                      color: Color(0xFF0A66C2), // LinkedIn blue
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Center(
                      child: Text(
                        'in',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationTabs() {
    return SizedBox(
      height: 100.h,
      child: AutoScrollingTabs(
        tabItems: [
          _buildTabItem('Profil ${controller.pageTitle.value}', () {
            Get.toNamed(AppRoutes.pusdiklatDetailPath, arguments: {
              'pageTitle': 'Profil ${controller.pageTitle.value}'
            });
          }),
          SizedBox(width: 12.w),
          _buildTabItem('Struktur Organisasi ${controller.pageTitle.value}', () {
            Get.toNamed(AppRoutes.pusdiklatDetailPath, arguments: {
              'pageTitle': 'Struktur Organisasi ${controller.pageTitle.value}'
            });
          }),
          SizedBox(width: 12.w),
          _buildTabItem('Struktur Cabang ${controller.pageTitle.value}', () {
            Get.toNamed(AppRoutes.pusdiklatDetailPath, arguments: {
              'pageTitle': 'Struktur Cabang ${controller.pageTitle.value}'
            });
          }),
        ],
        scrollSpeed: 10, // pixels per second
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        margin: EdgeInsets.only(top: 20.h),
      ),
    );
  }

  Widget _buildTabItem(String title, Function()? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: OneclickColors.mediumGrey),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: Colors.grey[700],
            ),
          ),
        ),
      ),
    );
  }
}
