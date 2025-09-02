import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/core/app_routes.dart';
import 'package:oneklik/modules/dashboard/controllers/home_list_controller.dart';
import 'package:oneklik/modules/dashboard/widgets/chip_selector.dart';
import 'package:oneklik/modules/dashboard/widgets/program_terkini_card.dart';

class HomeList extends GetView<HomeListController> {
  const HomeList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(controller.pageTitle.value),
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Get.back();
          },
          child: Icon(Icons.arrow_back),
        ),
      ),
      body: Container(
        height: ScreenUtil().screenHeight,
        width: ScreenUtil().screenWidth,
        child: Column(
          children: [
            if(controller.isProgramTerkini.value) ChipSelector(),
            if(controller.isProgramTerkini.value) Flexible(
              child: ListView.builder(
                itemCount: 5,
                  itemBuilder: (context, i) {
                    return ProgramTerkiniCard(
                      onTap: () => Get.toNamed(AppRoutes.detailDiklatPath),
                    );
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
