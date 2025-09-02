import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/constants/oneklik_colors.dart';
import 'package:oneklik/modules/dashboard/controllers/home_list_controller.dart';
import 'package:oneklik/modules/dashboard/widgets/diklat_header_widget.dart';

class ProgramTerkiniCard extends StatelessWidget {
  final Function()? onTap;
  const ProgramTerkiniCard({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    HomeListController controller = Get.find<HomeListController>();
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.all(12.w),
        padding: EdgeInsets.all(12.w),
        width: ScreenUtil().screenWidth,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: OneclickColors.lightGrey, width: 2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: 12.w,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Fixed aspect ratio image that scales responsively
                SizedBox(
                  width: 100.w, // Responsive width
                  child: AspectRatio(
                    aspectRatio: 1.0, // Square aspect ratio
                    child: Image.asset(
                      "assets/images/placeholder/program.png",
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Expanded(
                  // Use Expanded instead of Flexible for proper layout
                  child: Column(
                    spacing: 12.h,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Pengantar Nilai Dasar Bela Negara",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 12.sp,
                        ),
                      ),
                      Row(
                        spacing: 5.w,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.red,
                            radius: 15.r, // Make radius responsive
                          ),
                          Expanded(
                            // Use Expanded here too
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  "Kolonel Johnny Rahmat",
                                  style: Theme.of(context).textTheme.titleSmall,
                                ),
                                Text(
                                  "Widyaiswara Madya Pusdiklat Belneng\nBadiklat Kemhan Pusat Pendidikan dan Pelatihan Bela Negara",
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: Colors.grey,
                                        fontSize: 10.sp,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 40.h), // Add spacing between sections
            if (!controller.appController.getIsGuest.value)
              Row(
                children: [
                  Icon(Icons.calendar_month, color: Colors.grey),
                  Text(
                    "10 Oktober 2025 10:00",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 12.sp,
                    ),
                  ),
                  Expanded(child: SizedBox()),
                  Icon(Icons.hourglass_bottom, color: Colors.grey),
                  Text(
                    "10 Jam 50 Menit",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            if (!controller.appController.getIsGuest.value)
              SizedBox(height: 12.h),
            if (!controller.appController.getIsGuest.value)
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.control_point_duplicate_sharp, color: Colors.grey),
                  Text(
                    "20 JP",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 12.sp,
                    ),
                  ),
                  Expanded(child: SizedBox()),
                  Icon(Icons.people_outline, color: Colors.grey),
                  Text(
                    "50 Peserta",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            if (controller.appController.getIsGuest.value)
              Text(
                "Waktu Pendaftaran: 12 Sept - 31 Sept 2025",
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(color: Colors.grey, fontSize: 10.sp),
              ),
            SizedBox(height: 12.h),
            Divider(),
            SizedBox(height: 12.h),
            DiklatHeaderWidget(),
          ],
        ),
      ),
    );
  }
}
