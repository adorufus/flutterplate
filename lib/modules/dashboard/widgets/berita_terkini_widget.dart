import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneklik/components/card.dart';
import 'package:oneklik/modules/dashboard/widgets/see_full_items_button.dart';

class BeritaTerkiniWidget extends StatelessWidget {
  final String title;
  
  const BeritaTerkiniWidget({
    super.key,
    this.title = 'Berita Terkini',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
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
        SizedBox(height: 12),
        // News Cards
        SizedBox(
          height: 300.h,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            scrollDirection: Axis.horizontal,
            children: [
              CardComponent(cardType: CardType.beritaTerkini),
              CardComponent(cardType: CardType.beritaTerkini),
            ],
          ),
        ),
      ],
    );
  }
}
