import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneklik/components/card.dart';
import 'package:oneklik/modules/dashboard/widgets/chip_selector.dart';
import 'package:oneklik/modules/dashboard/widgets/see_full_items_button.dart';

class ProgramTerkiniWidget extends StatelessWidget {
  final String title;
  final bool showChipSelector;
  
  const ProgramTerkiniWidget({
    super.key,
    this.title = 'Program Terkini',
    this.showChipSelector = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header
        Padding(
          padding:  EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              SeeFullItemsButton(pageTitle: title),
            ],
          ),
        ),
        if (showChipSelector) SizedBox(height: 12),
        if (showChipSelector) ...[
          ChipSelector(),
          SizedBox(height: 16),
        ],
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
