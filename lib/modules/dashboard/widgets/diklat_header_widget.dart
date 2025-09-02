import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DiklatHeaderWidget extends StatelessWidget {
  final double imageRadius;
  final double textSize;
  const DiklatHeaderWidget({super.key, this.imageRadius = 20, this.textSize = 12});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          backgroundImage: AssetImage(
            'assets/images/matra/bela-negara.png',
          ),
          radius: imageRadius.r,
        ),
        SizedBox(width: 5.w),
        Text(
          "Pusdiklat Bela Negara",
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: Color(0xff6B7280), fontSize: textSize.sp),
        ),
        Expanded(child: SizedBox()),
        Text(
          "Diklat",
          style: Theme.of(
            context,
          ).textTheme.bodySmall?.copyWith(color: Color(0xff6B7280), fontSize: textSize.sp),
        ),
      ],
    );
  }
}

