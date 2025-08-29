import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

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
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _CategoryItem('assets/logo1.png', 'Pusdiklat\nBela Negara'),
                    _CategoryItem(
                      'assets/logo2.png',
                      'Pusdiklat\nManajemen Pertahanan',
                    ),
                    _CategoryItem('assets/logo3.png', 'Pusdiklat\nBahasa'),
                    _CategoryItem('assets/logo4.png', 'Pusdiklat\nTekfunghan'),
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(child: _ProgramCard()),
                    SizedBox(width: 12),
                    Expanded(child: _ProgramCard()),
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(child: _NewsCard()),
                    SizedBox(width: 12),
                    Expanded(child: _NewsCard()),
                  ],
                ),
              ),
              SizedBox(height: 24),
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

class _ProgramCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                'assets/program.jpg',
                height: 80,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Pengantar Nilai Dasar Bela Negara',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            SizedBox(height: 4),
            Text(
              'Kolonel Johnny Rahmat',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            SizedBox(height: 4),
            Row(
              children: [
                Chip(
                  label: Text('Bela Negara'),
                  backgroundColor: Colors.green[50],
                  labelStyle: TextStyle(fontSize: 10),
                ),
                SizedBox(width: 4),
                Chip(
                  label: Text('Diklat'),
                  backgroundColor: Colors.blue[50],
                  labelStyle: TextStyle(fontSize: 10),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NewsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              'assets/news.jpg',
              height: 80,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Acara Seminar Bahasa Prancis',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 2),
            child: Text(
              'Pusdiklat Bahasa',
              style: TextStyle(fontSize: 11, color: Colors.grey[600]),
            ),
          ),
        ],
      ),
    );
  }
}
