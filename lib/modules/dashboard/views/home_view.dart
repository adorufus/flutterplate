import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneklik/components/card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                color: Color.fromARGB(255, 17, 84, 46),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.account_circle,
                          color: Colors.green,
                          size: 36,
                        ),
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
              // Background header
              Container(
                height: 170,
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 17, 84, 46),
                ),
                child: Column(
                  children: [
                    // SizedBox(height: 48),
                    // Carousel
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: 16),
                      height: 150,
                      child: PageView(
                        children: [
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
                    _CategoryItem('assets/images/matra/bela-negara.png', 'Pusdiklat\nBela Negara'),
                    _CategoryItem(
                      'assets/images/matra/manajemen-pertahanan.png',
                      'Pusdiklat\nManajemen\nPertahanan',
                    ),
                    _CategoryItem('assets/images/matra/bahasa.png', 'Pusdiklat\nBahasa'),
                    _CategoryItem('assets/images/matra/tekfunghan.png', 'Pusdiklat\nTekfunghan'),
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
                    Text('Lihat Semua', style: TextStyle(color: Colors.blue)),
                  ],
                ),
              ),
              SizedBox(height: 12),
              // Program Filter Chips
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  spacing: 8,
                  children: [
                    _FilterChip(label: 'Semua', selected: true),
                    _FilterChip(label: 'Badiklat'),
                    _FilterChip(label: 'Pusdiklat Tekfunghan'),
                    _FilterChip(label: 'Pusdiklat Manajemen Pertahanan'),
                    _FilterChip(label: 'Pusdiklat Bahasa'),
                  ],
                ),
              ),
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
                    Text('Lihat Semua', style: TextStyle(color: Colors.blue)),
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
                    Text('Lihat Semua', style: TextStyle(color: Colors.blue)),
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

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  const _FilterChip({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(label),
      backgroundColor: selected ? Colors.blue : Colors.grey[200],
      labelStyle: TextStyle(color: selected ? Colors.white : Colors.black),
    );
  }
}
