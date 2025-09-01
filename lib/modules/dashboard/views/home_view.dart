import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/components/card.dart';
import 'package:oneklik/components/custom_button.dart';
import 'package:oneklik/constants/oneklik_colors.dart';
import 'package:oneklik/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:oneklik/modules/dashboard/widgets/chip_selector.dart';
import 'package:oneklik/modules/dashboard/widgets/see_full_items_button.dart';

class HomeView extends GetView<DashboardController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                color: OneclickColors.darkRed,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: SafeArea(
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          backgroundImage: AssetImage('assets/images/logo/badiklat.png'),
                        ),
                        SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Selamat Pagi',
                              style: TextStyle(fontSize: 14, color: Colors.white),
                            ),
                            Text(
                              'Supriman Rahmat',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        Icon(Icons.notifications_none, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ),
              // Background header
              Container(
                height: 170,
                decoration: BoxDecoration(
                  color: OneclickColors.darkRed,
                ),
                child: Column(
                  children: [
                    // SizedBox(height: 48),
                    // Carousel
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 16),
                      height: 150,
                      child: PageView(
                        pageSnapping: true,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/banner/fotobareng.jpg',
                              fit: BoxFit.cover,
                            ),
                          ),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/images/banner/fotobareng.jpg',
                              fit: BoxFit.cover,
                            ),
                          ),
                          // Add more images if needed
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              // Categories
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _CategoryItem(
                      'assets/images/matra/bela-negara.png',
                      'Pusdiklat\nBela Negara',
                    ),
                    _CategoryItem(
                      'assets/images/matra/manajemen-pertahanan.png',
                      'Pusdiklat\nManajemen\nPertahanan',
                    ),
                    _CategoryItem(
                      'assets/images/matra/bahasa.png',
                      'Pusdiklat\nBahasa',
                    ),
                    _CategoryItem(
                      'assets/images/matra/tekfunghan.png',
                      'Pusdiklat\nTekfunghan',
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              if (!controller.isSkipAuth.value)
                Container(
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
                ),
              SizedBox(height: 24),
              // Program Terkini
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Program Terkini',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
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
              SizedBox(height: 24),
              // Berita Terkini
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Berita Terkini',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SeeFullItemsButton(pageTitle: "Berita Terkini"),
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
              SizedBox(height: 24),
              // Berita Terkini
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
          ),
        ),
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final String image;
  final String label;

  const _CategoryItem(this.image, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(radius: 28, backgroundImage: AssetImage(image)),
        SizedBox(height: 6),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
