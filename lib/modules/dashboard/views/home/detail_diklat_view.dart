import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/constants/oneklik_colors.dart';
import 'package:oneklik/modules/dashboard/widgets/diklat_header_widget.dart';

class DetailDiklatView extends GetView {
  const DetailDiklatView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Diklat'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Column(
              spacing: 20.h,
              children: [
                DiklatHeaderWidget(
                  imageRadius: 30,
                ),
                SizedBox(
                  height: 300.h,
                  width: ScreenUtil().screenWidth,
                  child: Image.asset("assets/images/placeholder/program2.png", fit: BoxFit.cover,),
                ),
                Row(
                  children: [
                    Text("Waktu Pendaftaran:", style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: OneclickColors.darkGrey,
                    )),
                    Expanded(child: SizedBox()),
                    Text("12 Sept - 31 Sept 2025:", style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: OneclickColors.darkGrey,
                    ))
                  ],
                ),
                Row(
                  children: [
                    Text("Waktu Pelaksanaan:", style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: OneclickColors.darkGrey,
                    )),
                    Expanded(child: SizedBox()),
                    Text("10 Oktober 2025 10:00", style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: OneclickColors.darkGrey,
                    ))
                  ],
                ),
              ],
            ),
          ),
        ),
      )
    );
  }
}
