import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneklik/components/card.dart';
import 'package:oneklik/modules/dashboard/widgets/chip_selector.dart';
import 'package:oneklik/modules/dashboard/widgets/see_full_items_button.dart';

class ProgramTerkiniWidget extends StatelessWidget {
  const ProgramTerkiniWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Program Terkini
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Program Terkini',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              SeeFullItemsButton(pageTitle: "Program Terkini"),
            ],
          ),
        ),
        SizedBox(height: 12),
        ChipSelector(),
        SizedBox(height: 16),
        // Program Cards
        SizedBox(
          height: 360.h,
          width: ScreenUtil().screenWidth,
          child: ListView(
            padding: EdgeInsets.all(10.w),
            scrollDirection: Axis.horizontal,
            children: [
              CardComponent(cardType: CardType.programTerkini),
              CardComponent(cardType: CardType.programTerkini),
            ],
          ),
        ),
      ],
    );
  }
}
