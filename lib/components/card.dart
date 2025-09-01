import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum CardType { programTerkini, beritaTerkini, galeriFoto }

class CardComponent extends StatelessWidget {
  final CardType cardType;
  final String imagePath;
  final String title;
  final String subtitle;
  final double elevation;
  final BorderRadiusGeometry borderRadius;

  const CardComponent({
    super.key,
    required this.cardType,
    this.imagePath = 'assets/images/banner/fotobareng.jpg',
    this.title = 'Acara Seminar Bahasa Prancis',
    this.subtitle = 'Pusdiklat Bahasa',
    this.elevation = 2.0,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
  });

  CardComponent copyWith({
    CardType? cardType,
    String? imagePath,
    String? title,
    String? subtitle,
    double? elevation,
    BorderRadiusGeometry? borderRadius,
  }) {
    return CardComponent(
      cardType: cardType ?? this.cardType,
      imagePath: imagePath ?? this.imagePath,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      elevation: elevation ?? this.elevation,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200.w,
      height: 220.h,
      child: Card(
        elevation: elevation,
        shape: RoundedRectangleBorder(borderRadius: borderRadius),
        child: buildCard(context),
      ),
    );
  }

  Radius _getTopRadius() {
    if (borderRadius is BorderRadius) {
      final br = borderRadius as BorderRadius;
      // If topLeft and topRight are equal, use that radius.
      if (br.topLeft == br.topRight) {
        return br.topLeft;
      }
    }
    return Radius.zero;
  }

  Widget buildCard(BuildContext context) {
    switch (cardType) {
      case CardType.beritaTerkini:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: _getTopRadius()),
              child: Image.asset(imagePath, fit: BoxFit.cover),
            ),
            Padding(
              padding: EdgeInsets.all(8.0.w),
              child: Text(
                title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13.sp),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0.w, vertical: 2.h),
              child: Row(
                spacing: 5.w,
                children: [
                  CircleAvatar(
                    backgroundImage: AssetImage(
                      'assets/images/matra/bahasa.png',
                    ),
                    radius: 20.r,
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 11.sp, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        );
      case CardType.programTerkini:
        return Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  height: 100.h,
                  width: ScreenUtil().screenWidth,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                'Pengantar Nilai Dasar Bela Negara',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
              ),
              SizedBox(height: 4.h),
              Text(
                'Kolonel Johnny Rahmat',
                style: TextStyle(fontSize: 12.sp, color: Colors.grey[600]),
              ),
              SizedBox(height: 4.h),
              Divider(),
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
      case CardType.galeriFoto:
        return ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: Stack(
            children: [
              // Background image
              Image.asset(imagePath, fit: BoxFit.cover),
              // Dark overlay at the bottom
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: EdgeInsets.all(12.w),
                  color: Colors.black.withAlpha(150),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Foto Acara Seminar",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        "Asep Suratman",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 10.sp,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        "12/06/2025 12:30",
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 10.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
    }
  }
}
