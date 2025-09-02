import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneklik/components/custom_button.dart';
import 'package:oneklik/constants/oneklik_colors.dart';

class ProgramBerlangsungWidget extends StatelessWidget {
  const ProgramBerlangsungWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      width: ScreenUtil().screenWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: BoxBorder.all(color: Color(0xffE5E7EB)),
        color: Color(0xffF9FAFB),
      ),
      padding: EdgeInsets.all(12.w),
      child: Column(
        spacing: 12.h,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "Program Berlangsung",
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              Expanded(child: SizedBox()),
              GestureDetector(
                onTap: () {},
                behavior: HitTestBehavior.opaque,
                child: Icon(
                  Icons.arrow_forward,
                  color: OneclickColors.darkBlue,
                ),
              ),
            ],
          ),
          RichText(
            text: TextSpan(
              style: TextStyle(color: Colors.black),
              children: [
                TextSpan(
                  text: "74%",
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(
                    color: OneclickColors.darkBlue,
                    fontSize: 23.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: " dari 3 program",
                  style: TextStyle(fontSize: 14.sp),
                ),
              ],
            ),
          ),
          LinearProgressIndicator(
            value: .74,
            valueColor: AlwaysStoppedAnimation<Color>(
              Color(0xff0D9488),
            ),
            borderRadius: BorderRadius.circular(5),
            minHeight: 10.h,
          ),
          Text(
            "Terakhir dipelajari:",
            style: TextStyle(color: Colors.black),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              border: BoxBorder.all(color: Color(0xffE5E7EB)),
              color: Colors.white,
            ),
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12.h,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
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
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: Color(0xff6B7280)),
                    ),
                    Expanded(child: SizedBox()),
                    Text(
                      "Diklat",
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: Color(0xff6B7280)),
                    ),
                  ],
                ),
                Text(
                  "Pengantar Nilai Dasar Pancasila dan Pertahanan",
                ),
                CustomButton(
                  buttonType: ButtonType.outlined,
                  text: "Lanjutkan",
                  borderColor: OneclickColors.darkBlue,
                  textColor: OneclickColors.darkBlue,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              border: BoxBorder.all(color: Color(0xffE5E7EB)),
              color: Colors.white,
            ),
            padding: EdgeInsets.all(12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 12.h,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      backgroundImage: AssetImage(
                        'assets/images/matra/bahasa.png',
                      ),
                      radius: 20.r,
                    ),
                    SizedBox(width: 5.w),
                    Text(
                      "Pusdiklat Bahasa",
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: Color(0xff6B7280)),
                    ),
                    Expanded(child: SizedBox()),
                    Text(
                      "Diklat",
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(color: Color(0xff6B7280)),
                    ),
                  ],
                ),
                Text(
                  "Pengantar Bahasa Thailand - Hubungan dengan Kerajaan",
                ),
                CustomButton(
                  buttonType: ButtonType.outlined,
                  text: "Lanjutkan",
                  borderColor: OneclickColors.darkBlue,
                  textColor: OneclickColors.darkBlue,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
