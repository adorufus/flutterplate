import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneklik/components/card.dart';
import 'package:oneklik/modules/dashboard/widgets/see_full_items_button.dart';

class GaleriFotoWidget extends StatelessWidget {
  const GaleriFotoWidget({super.key});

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
                'Galeri Foto',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SeeFullItemsButton(pageTitle: "Galeri Foto"),
            ],
          ),
        ),
        SizedBox(height: 12),
        SizedBox(
          height: 200.h,
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            scrollDirection: Axis.horizontal,
            children: [
              CardComponent(cardType: CardType.galeriFoto),
              CardComponent(cardType: CardType.galeriFoto),
            ],
          ),
        ),
      ],
    );
  }
}
