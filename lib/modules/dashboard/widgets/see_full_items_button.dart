import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/constants/oneklik_colors.dart';
import 'package:oneklik/core/app_routes.dart';

class SeeFullItemsButton extends StatelessWidget {
  final String pageTitle;
  const SeeFullItemsButton({super.key, required this.pageTitle});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Get.toNamed(AppRoutes.homeListPath, arguments: {
          "pageTitle": pageTitle
        }),
        child: Text('Lihat Semua', style: TextStyle(color: OneclickColors.darkBlue, fontSize: 12.sp, fontWeight: FontWeight.w500)));
  }
}
