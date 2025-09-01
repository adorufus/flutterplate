import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oneklik/components/chip_builder.dart';

class ChipSelector extends StatelessWidget {
  const ChipSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Wrap(
        spacing: 8,
        children: [
          ChipBuilder(label: 'Semua', selected: true),
          ChipBuilder(label: 'Badiklat'),
          ChipBuilder(label: 'Pusdiklat Tekfunghan'),
          ChipBuilder(label: 'Pusdiklat Manajemen Pertahanan'),
          ChipBuilder(label: 'Pusdiklat Bahasa'),
        ],
      ),
    );
  }
}
