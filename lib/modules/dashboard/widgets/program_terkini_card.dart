import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneklik/constants/oneklik_colors.dart';

class ProgramTerkiniCard extends StatelessWidget {
  const ProgramTerkiniCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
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
              Expanded( // Use Expanded instead of Flexible for proper layout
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
                        Expanded( // Use Expanded here too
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
                                    ?.copyWith(color: Colors.grey, fontSize: 10.sp),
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
          Row(
            children: [
              Icon(Icons.calendar_month, color: Colors.grey,),
              Text(
                "10 Oktober 2025 10:00",
                style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp
                ),
              ),
              Expanded(child: SizedBox()),
              Icon(Icons.hourglass_bottom, color: Colors.grey,),
              Text(
                "10 Jam 50 Menit",
                style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(Icons.control_point_duplicate_sharp, color: Colors.grey,),
              Text(
                "20 JP",
                style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp
                ),
              ),
              Expanded(child: SizedBox()),
              Icon(Icons.people_outline, color: Colors.grey,),
              Text(
                "50 Peserta",
                style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h,),
          Divider(),
          SizedBox(height: 12.h,),
          Row(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage(
                  'assets/images/matra/bela-negara.png',
                ),
                radius: 20.r,
              ),
              SizedBox(width: 5.w),
              Text(
                "Bela Negara",
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Color(0xff6B7280)),
              ),
              Expanded(child: SizedBox()),
              Text(
                "Diklat",
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: Color(0xff6B7280)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}