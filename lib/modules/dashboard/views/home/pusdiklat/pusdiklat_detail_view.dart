import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/components/custom_button.dart';

class PusdiklatDetailView extends GetView {
  const PusdiklatDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments = Get.arguments;
    final pageTitle = arguments['pageTitle'];

    return Scaffold(
      appBar: AppBar(title: Text(pageTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("""
PUSAT PENDIDIKAN DAN PELATIHAN BELA NEGARA
Pusdiklat Bela Negara merupakan unsur pelaksana sebagian tugas Badiklat Kemhan, yang tugas pokok dan fungsinya menyelenggarakan pendidikan dan pelatihan (Diklat) di bidang pembentukan kader bela negara. Jenis Diklat yang dilaksanakan meliputi Diklat Kader Bela Negara bidang Pendidikan, Diklat Kader Bela Negara bidang Pekerjaan, Diklat Kader Bela Negara bidang Masyarakat dan Diklat Fasilitator Bela Negara.
Dengan moto Inkud Prabeda Ngelar Angsab yaitu Persempit Perbedaan Perluas Persamaan.
\nMETODE DIKLAT
Metode Diklat menggunakan pendekatan andragogi yang meliputi: ceramah, diskusi, seminar, praktek, studi kasus, studi banding dan simulasi.
\nTENAGA PENGAJAR/WIDYAISWARA
Widyaiswara berasal dari pejabat Fungsional dan Struktural Kemhan dan TNI, LAN RI, Kemkeu, Kemkes, Kemkumham, pakar, praktisi dan akademisi yang kompeten di bidangnya antara lain dari Universitas Indonesia (UI), Institut Teknologi Bandung (ITB), id-SIRTI, Yayasan Bina Utama dan lain-lain.
\nPRASARANA DAN SARANA
Sarana dan Prasarana Diklat telah memenuhi standar pendidikan modern dengan tersedianya: ruang teater, ruang kelas modern, ruang diskusi, laboratorium komputer, workshop teknisi komputer, perpustakaan, ruang fitness, ruang rekreasi, tempat ibadah,ruang makan, kantin, koperasi, asrama, sarana olah raga dan Poliklinik.
        """, style: TextStyle(fontSize: 16.sp)),
                CustomButton(
                  text: "Bagikan",
                  onPressed: () {},
                  buttonType: ButtonType.outlined,
                  borderWidth: 2,
                  textStyle: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
