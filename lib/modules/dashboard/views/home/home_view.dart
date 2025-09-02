import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/constants/diklat_type.dart';
import 'package:oneklik/constants/oneklik_colors.dart';
import 'package:oneklik/modules/dashboard/controllers/dashboard_controller.dart';
import 'package:oneklik/modules/dashboard/widgets/berita_terkini_widget.dart';
import 'package:oneklik/modules/dashboard/widgets/galeri_foto_widget.dart';
import 'package:oneklik/modules/dashboard/widgets/program_berlangsung_widget.dart';
import 'package:oneklik/modules/dashboard/widgets/program_terkini_widget.dart';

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
                          backgroundImage: AssetImage(
                            'assets/images/logo/badiklat.png',
                          ),
                        ),
                        SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Selamat Pagi',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.white,
                              ),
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
                decoration: BoxDecoration(color: OneclickColors.darkRed),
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
                      diklatType: DiklatType.belaNegara,
                    ),
                    _CategoryItem(
                      'assets/images/matra/manajemen-pertahanan.png',
                      'Pusdiklat\nManajemen\nPertahanan',
                      diklatType: DiklatType.manajemenPertahanan,
                    ),
                    _CategoryItem(
                      'assets/images/matra/bahasa.png',
                      'Pusdiklat\nBahasa',
                      diklatType: DiklatType.bahasa,
                    ),
                    _CategoryItem(
                      'assets/images/matra/tekfunghan.png',
                      'Pusdiklat\nTekfunghan',
                      diklatType: DiklatType.tekfunghan,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              if (!controller.isSkipAuth.value) ProgramBerlangsungWidget(),
              SizedBox(height: 24),
              ProgramTerkiniWidget(),
              SizedBox(height: 24),
              BeritaTerkiniWidget(),
              SizedBox(height: 24),
              GaleriFotoWidget(),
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
  final DiklatType? diklatType;

  const _CategoryItem(this.image, this.label, {this.diklatType});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        switch(diklatType) {

          case null:
            // TODO: Handle this case.
            throw UnimplementedError();
          case DiklatType.belaNegara:
            // TODO: Handle this case.
            throw UnimplementedError();
          case DiklatType.manajemenPertahanan:
            // TODO: Handle this case.
            throw UnimplementedError();
          case DiklatType.bahasa:
            // TODO: Handle this case.
            throw UnimplementedError();
          case DiklatType.tekfunghan:
            // TODO: Handle this case.
            throw UnimplementedError();
        }
      },
      child: Column(
        children: [
          CircleAvatar(radius: 28, backgroundImage: AssetImage(image)),
          SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
